#!/usr/bin/env python3
"""
Zero-dependency Python 3 client for Ultimate 3D Studio's embedded MCP v2.0.0 Server.

Environment variables:
  U3DS_MCP_URL   - Default: http://127.0.0.1:8765/mcp
  U3DS_MCP_TOKEN - Session Bearer token copied from Ultimate 3D Studio (never hardcode)
"""

from __future__ import annotations

import argparse
import base64
import json
import os
import sys
import urllib.error
import urllib.request
from pathlib import Path
from typing import Any, Dict, List, Optional


class U3dsMcpClient:
    """JSON-RPC 2.0 HTTP client for Ultimate 3D Studio MCP v2.0.0."""

    def __init__(
        self,
        url: Optional[str] = None,
        token: Optional[str] = None,
        timeout: int = 45,
    ) -> None:
        self.url = (url or os.environ.get("U3DS_MCP_URL") or "http://127.0.0.1:8765/mcp").strip()
        self.token = (token if token is not None else os.environ.get("U3DS_MCP_TOKEN", "")).strip()
        self.timeout = timeout
        self._request_id = 0

    def _next_id(self) -> int:
        self._request_id += 1
        return self._request_id

    def rpc(self, method: str, params: Optional[Dict[str, Any]] = None) -> Dict[str, Any]:
        payload: Dict[str, Any] = {
            "jsonrpc": "2.0",
            "id": self._next_id(),
            "method": method,
        }
        if params is not None:
            payload["params"] = params

        headers = {
            "Content-Type": "application/json",
            "Accept": "application/json",
            "User-Agent": "ultimate-3d-studio-skills-client/2.0.0",
        }
        if self.token:
            headers["Authorization"] = f"Bearer {self.token}"

        request = urllib.request.Request(
            self.url,
            data=json.dumps(payload).encode("utf-8"),
            headers=headers,
            method="POST",
        )
        try:
            with urllib.request.urlopen(request, timeout=self.timeout) as response:
                raw = response.read().decode("utf-8")
        except urllib.error.HTTPError as exc:
            detail = exc.read().decode("utf-8", errors="replace")
            raise RuntimeError(f"HTTP {exc.code} from {self.url}: {detail}") from exc
        except urllib.error.URLError as exc:
            raise RuntimeError(
                f"Unable to reach Ultimate 3D Studio MCP server at {self.url}: {exc.reason}"
            ) from exc

        data = json.loads(raw)
        if "error" in data and data["error"] is not None:
            raise RuntimeError(f"MCP RPC error: {json.dumps(data['error'])}")
        return data.get("result", {})

    def initialize(self) -> Dict[str, Any]:
        return self.rpc(
            "initialize",
            {
                "protocolVersion": "2024-11-05",
                "capabilities": {},
                "clientInfo": {
                    "name": "ultimate-3d-studio-skills-cli",
                    "version": "2.0.0",
                },
            },
        )

    def list_tools(self) -> List[Dict[str, Any]]:
        result = self.rpc("tools/list", {})
        return list(result.get("tools", []))

    def call_tool(self, name: str, arguments: Optional[Dict[str, Any]] = None) -> Dict[str, Any]:
        return self.rpc(
            "tools/call",
            {
                "name": name,
                "arguments": arguments or {},
            },
        )


def save_first_image_block(result: Dict[str, Any], output_path: Path) -> bool:
    """Decode and save the first MCP image content block if present."""
    for block in result.get("content", []):
        if block.get("type") == "image" and block.get("data"):
            output_path.parent.mkdir(parents=True, exist_ok=True)
            output_path.write_bytes(base64.b64decode(block["data"]))
            return True
    return False


def main(argv: Optional[List[str]] = None) -> int:
    parser = argparse.ArgumentParser(
        description="CLI client for Ultimate 3D Studio embedded MCP v2.0.0 server."
    )
    parser.add_argument("--url", help="MCP endpoint URL (overrides U3DS_MCP_URL)")
    parser.add_argument("--token", help="MCP Bearer token (overrides U3DS_MCP_TOKEN)")
    parser.add_argument("--ping", action="store_true", help="Run initialize handshake and print serverInfo")
    parser.add_argument("--list-tools", action="store_true", help="List all registered MCP tools")
    parser.add_argument("--call", metavar="TOOL_NAME", help="Invoke an MCP tool by name")
    parser.add_argument("--args", default="{}", help="JSON string of tool arguments for --call")
    parser.add_argument("--save-image", metavar="FILE", help="Save returned MCP image block to file")
    parser.add_argument("--timeout", type=int, default=45, help="HTTP request timeout in seconds")

    args = parser.parse_args(argv)
    client = U3dsMcpClient(url=args.url, token=args.token, timeout=args.timeout)

    if args.ping:
        info = client.initialize()
        print(json.dumps(info, indent=2))
        return 0

    if args.list_tools:
        client.initialize()
        tools = client.list_tools()
        print(f"Connected to {client.url} — {len(tools)} MCP tools available:")
        for tool in tools:
            print(f"  - {tool['name']}: {tool.get('description', '')}")
        return 0

    if args.call:
        try:
            tool_args = json.loads(args.args)
            if not isinstance(tool_args, dict):
                raise ValueError("--args must decode to a JSON object")
        except Exception as exc:
            print(f"Invalid --args JSON: {exc}", file=sys.stderr)
            return 2

        result = client.call_tool(args.call, tool_args)
        if args.save_image:
            saved = save_first_image_block(result, Path(args.save_image))
            if saved:
                print(f"Saved viewport image to {args.save_image}")
            else:
                print("Warning: Response contained no image block.", file=sys.stderr)

        # Avoid dumping huge base64 strings to stdout when displaying results
        sanitized = dict(result)
        if "content" in sanitized and isinstance(sanitized["content"], list):
            clean_blocks = []
            for block in sanitized["content"]:
                if block.get("type") == "image" and block.get("data"):
                    clean_blocks.append(
                        {
                            "type": "image",
                            "mimeType": block.get("mimeType"),
                            "dataBytes": len(block["data"]),
                        }
                    )
                else:
                    clean_blocks.append(block)
            sanitized["content"] = clean_blocks

        print(json.dumps(sanitized, indent=2))
        return 1 if result.get("isError") else 0

    parser.print_help()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
