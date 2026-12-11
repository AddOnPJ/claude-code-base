# addon-base: install personal rules and the plugin for every project on this PC (Windows / PowerShell)
#
#   powershell -ExecutionPolicy Bypass -File .\scripts\install-user.ps1                     # plugin only
#   powershell -ExecutionPolicy Bypass -File .\scripts\install-user.ps1 -Rules my-rules.md  # plugin + personal rules
#
# Safe to run again. ~/.claude/CLAUDE.md is backed up, and only the part between the
# "addon-base:user BEGIN/END" markers is replaced; every other line is kept.
param([string]$Rules = "")

$ErrorActionPreference = "Stop"

if ($Rules -ne "") {
    if (-not (Test-Path $Rules)) { throw "Rules file not found: $Rules" }
    $block = Get-Content -Raw -Encoding UTF8 $Rules
    if ($block -notmatch 'addon-base:user BEGIN') {
        $block = "<!-- addon-base:user BEGIN -->`r`n" + $block.TrimEnd() + "`r`n<!-- addon-base:user END -->`r`n"
    }
    $claudeDir = Join-Path $HOME ".claude"
    $target = Join-Path $claudeDir "CLAUDE.md"
    New-Item -ItemType Directory -Force -Path $claudeDir | Out-Null
    if (Test-Path $target) {
        $stamp = Get-Date -Format "yyyyMMdd-HHmmss"
        Copy-Item $target "$target.bak-$stamp"
        $current = Get-Content -Raw -Encoding UTF8 $target
        $pattern = '(?s)<!-- addon-base:user BEGIN.*?addon-base:user END -->\r?\n?'
        if ($current -match $pattern) {
            $new = [regex]::Replace($current, $pattern, [System.Text.RegularExpressions.MatchEvaluator]{ param($m) $block })
        } else {
            $new = $current.TrimEnd() + "`r`n`r`n" + $block
        }
        Write-Host "Updated ~/.claude/CLAUDE.md (backup: CLAUDE.md.bak-$stamp)"
    } else {
        $new = $block
        Write-Host "Created ~/.claude/CLAUDE.md"
    }
    [System.IO.File]::WriteAllText($target, $new, (New-Object System.Text.UTF8Encoding $false))
}

if (Get-Command claude -ErrorAction SilentlyContinue) {
    claude plugin marketplace add AddOnPJ/claude-code-base
    claude plugin install addon-base@addonpj
    claude plugin marketplace update addonpj
    Write-Host "Installed addon-base. Restart Claude Code to load it."
} else {
    Write-Host "claude command not found. In Claude Code, run:"
    Write-Host "  /plugin marketplace add AddOnPJ/claude-code-base"
    Write-Host "  /plugin install addon-base@addonpj"
}
