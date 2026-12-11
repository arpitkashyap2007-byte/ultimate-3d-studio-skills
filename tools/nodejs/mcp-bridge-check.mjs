#!/usr/bin/env node
/**
 * Ultimate 3D Studio MCP v2.0.0 Connectivity & Tool Count Health Check (Node.js 18+)
 *
 * Environment variables:
 *   U3DS_MCP_URL   - Default: http://127.0.0.1:8765/mcp
 *   U3DS_MCP_TOKEN - Session Bearer token from Ultimate 3D Studio
 */

const url = (process.env.U3DS_MCP_URL || "http://127.0.0.1:8765/mcp").trim();
const token = (process.env.U3DS_MCP_TOKEN || "").trim();

async function rpc(id, method, params = {}) {
  const headers = {
    "Content-Type": "application/json",
    Accept: "application/json",
  };
  if (token) {
    headers.Authorization = `Bearer ${token}`;
  }

  const response = await fetch(url, {
    method: "POST",
    headers,
    body: JSON.stringify({ jsonrpc: "2.0", id, method, params }),
  });

  if (!response.ok) {
    const body = await response.text();
    throw new Error(`HTTP ${response.status}: ${body}`);
  }
  const json = await response.json();
  if (json.error) {
    throw new Error(`MCP RPC Error: ${JSON.stringify(json.error)}`);
  }
  return json.result;
}

async function main() {
  console.log(`[u3ds-check] Connecting to ${url} ...`);
  const init = await rpc(1, "initialize", {
    protocolVersion: "2024-11-05",
    capabilities: {},
    clientInfo: { name: "ultimate-3d-studio-skills-node", version: "2.0.0" },
  });

  const serverInfo = init.serverInfo || {};
  console.log(
    `[u3ds-check] Handshake OK: ${serverInfo.name || "unknown"} v${serverInfo.version || "?"} (protocol ${init.protocolVersion || "?"})`
  );

  const listResult = await rpc(2, "tools/list", {});
  const tools = Array.isArray(listResult.tools) ? listResult.tools : [];
  console.log(`[u3ds-check] Registered MCP tools: ${tools.length}`);

  if (tools.length < 35) {
    console.warn(`[u3ds-check] Warning: Expected 35 MCP v2.0.0 tools, found ${tools.length}.`);
  }
}

main().catch((err) => {
  console.error(`[u3ds-check] Failed: ${err.message}`);
  process.exit(1);
});
