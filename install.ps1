# ──────────────────────────────────────────────────────────
# kai-presentation skill installer (PowerShell)
# Works on Windows PowerShell 5.1+ and PowerShell Core 7+
# ──────────────────────────────────────────────────────────
$ErrorActionPreference = "Stop"

$SkillName = "kai-presentation"
$ClaudeDir = Join-Path $env:USERPROFILE ".claude"
$SkillsDir = Join-Path $ClaudeDir "skills"
$Target    = Join-Path $SkillsDir $SkillName

# Find repo root (directory containing this script)
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$Source    = Join-Path $ScriptDir $SkillName

if (-not (Test-Path (Join-Path $Source "SKILL.md"))) {
    Write-Error "SKILL.md not found in $Source. Run this script from the repo root."
    exit 1
}

# Create skills directory if needed
if (-not (Test-Path $SkillsDir)) {
    New-Item -ItemType Directory -Path $SkillsDir -Force | Out-Null
}

# Remove previous install
if (Test-Path $Target) {
    Write-Host "Removing previous install at $Target"
    Remove-Item -Recurse -Force $Target
}

# Copy skill
Copy-Item -Recurse -Path $Source -Destination $Target

Write-Host ""
Write-Host "Installed $SkillName to $Target"
Write-Host "Restart Claude Code to pick up the new skill."
