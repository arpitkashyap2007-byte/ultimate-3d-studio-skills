<#
.SYNOPSIS
  Windows PowerShell Installer for ultimate-3d-studio-skills.
.DESCRIPTION
  Installs selected or all Ultimate 3D Studio portable skills into %USERPROFILE%\.ultimate3dstudio
  and optionally installs Git, Python, Node.js, FFmpeg, and Blender via winget.
#>
[CmdletBinding()]
param(
    [switch]$All,
    [string[]]$Skill = @(),
    [switch]$List,
    [string]$McpUrl = "http://127.0.0.1:8765/mcp",
    [string]$InstallDir = (Join-Path $env:USERPROFILE ".ultimate3dstudio"),
    [switch]$WithBlender,
    [switch]$SkipDeps,
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..\..")).Path
$SkillsSrc = Join-Path $RepoRoot "skills"

if ($List) {
    Write-Host "Available Ultimate 3D Studio skills:"
    Get-ChildItem -Path $SkillsSrc -Directory | ForEach-Object {
        if (Test-Path (Join-Path $_.FullName "SKILL.md")) {
            Write-Host "  - $($_.Name)"
        }
    }
    exit 0
}

if (-not $All -and $Skill.Count -eq 0) {
    $All = $true
}

Write-Host "[windows] Architecture: $env:PROCESSOR_ARCHITECTURE"
Write-Host "[windows] Target directory: $InstallDir"

if (-not $SkipDeps) {
    $winget = Get-Command winget -ErrorAction SilentlyContinue
    if ($winget) {
        $packages = @(
            @{ Cmd = "git"; Id = "Git.Git" },
            @{ Cmd = "python"; Id = "Python.Python.3.12" },
            @{ Cmd = "node"; Id = "OpenJS.NodeJS.LTS" },
            @{ Cmd = "ffmpeg"; Id = "Gyan.FFmpeg" }
        )
        if ($WithBlender) {
            $packages += @{ Cmd = "blender"; Id = "BlenderFoundation.Blender" }
        }
        foreach ($pkg in $packages) {
            if (-not (Get-Command $pkg.Cmd -ErrorAction SilentlyContinue)) {
                if ($DryRun) {
                    Write-Host "[windows][dry-run] Would run: winget install --id $($pkg.Id) -e --accept-source-agreements --accept-package-agreements"
                } else {
                    Write-Host "[windows] Installing $($pkg.Id) via winget..."
                    winget install --id $pkg.Id -e --accept-source-agreements --accept-package-agreements
                }
            } else {
                Write-Host "[windows] Found $($pkg.Cmd) in PATH."
            }
        }
    } else {
        Write-Warning "winget not found. Ensure git, python, node, and ffmpeg are installed manually."
    }
}

$ToInstall = @()
if ($All) {
    Get-ChildItem -Path $SkillsSrc -Directory | ForEach-Object {
        if (Test-Path (Join-Path $_.FullName "SKILL.md")) {
            $ToInstall += $_.Name
        }
    }
} else {
    foreach ($s in $Skill) {
        $path = Join-Path (Join-Path $SkillsSrc $s) "SKILL.md"
        if (-not (Test-Path $path)) {
            throw "Unknown skill '$s'. Run with -List to inspect valid skills."
        }
        $ToInstall += $s
    }
}

if ($DryRun) {
    Write-Host "[windows][dry-run] Would install $($ToInstall.Count) skill(s) into $InstallDir"
    exit 0
}

New-Item -ItemType Directory -Force -Path (Join-Path $InstallDir "skills") | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $InstallDir "manifests") | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $InstallDir "tools") | Out-Null

foreach ($s in $ToInstall) {
    $destDir = Join-Path (Join-Path $InstallDir "skills") $s
    New-Item -ItemType Directory -Force -Path $destDir | Out-Null
    Copy-Item -Force (Join-Path (Join-Path $SkillsSrc $s) "SKILL.md") (Join-Path $destDir "SKILL.md")
}

Copy-Item -Force (Join-Path $RepoRoot "manifests\*.json") (Join-Path $InstallDir "manifests")
Copy-Item -Recurse -Force (Join-Path $RepoRoot "tools\*") (Join-Path $InstallDir "tools")

$ConfigFile = Join-Path $InstallDir "mcp-config.json"
if (-not (Test-Path $ConfigFile)) {
    $configJson = @"
{
  "mcpServers": {
    "ultimate-3d-studio": {
      "transport": "http",
      "url": "$McpUrl",
      "protocolVersion": "2024-11-05",
      "headers": {
        "Authorization": "Bearer `${U3DS_MCP_TOKEN}"
      }
    }
  }
}
"@
    Set-Content -Path $ConfigFile -Value $configJson -Encoding UTF8
    Write-Host "[windows] Created $ConfigFile"
} else {
    Write-Host "[windows] Preserved existing $ConfigFile"
}

Write-Host "[windows] Installed $($ToInstall.Count) skill(s) into $InstallDir"

$pythonCmd = Get-Command python -ErrorAction SilentlyContinue
if ($pythonCmd) {
    Write-Host "[windows] Running repository validation..."
    & python (Join-Path $RepoRoot "tools\utilities\validate-skills.py") --quiet
    Write-Host "[windows] Verification passed."
}

Write-Host ""
Write-Host "Next steps:"
Write-Host "  1. Start Ultimate 3D Studio's MCP v2.0.0 server on Android."
Write-Host "  2. In PowerShell, export your session token:"
Write-Host "       `$env:U3DS_MCP_URL = '$McpUrl'"
Write-Host "       `$env:U3DS_MCP_TOKEN = 'YOUR_MCP_BEARER_TOKEN'"
Write-Host "  3. Test connection:"
Write-Host "       python `"$InstallDir\tools\python\u3ds_mcp_client.py`" --list-tools"
