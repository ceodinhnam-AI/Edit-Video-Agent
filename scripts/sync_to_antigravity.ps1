<#
.SYNOPSIS
    Đồng bộ Plugins & Skills từ Repo "Edit Video Agent" vào Antigravity (%USERPROFILE%\.gemini\config\).
#>
$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
$agyConfig = Join-Path $env:USERPROFILE ".gemini\config"

$pluginsSrc = Join-Path $repoRoot "plugins"
$skillsSrc  = Join-Path $repoRoot "skills"

if (Test-Path $pluginsSrc) {
    Get-ChildItem $pluginsSrc -Directory | ForEach-Object {
        $dst = Join-Path $agyConfig "plugins\$($_.Name)"
        robocopy $_.FullName $dst /E /XD .git node_modules .venv __pycache__ /NFL /NDL /NJH /NJS /NC /NS | Out-Null
        Write-Host "[SYNC] Plugin: $($_.Name) -> $dst" -ForegroundColor Green
    }
}

if (Test-Path $skillsSrc) {
    Get-ChildItem $skillsSrc -Directory | ForEach-Object {
        $dst = Join-Path $agyConfig "skills\$($_.Name)"
        robocopy $_.FullName $dst /E /XD .git node_modules .venv __pycache__ /NFL /NDL /NJH /NJS /NC /NS | Out-Null
        Write-Host "[SYNC] Skill : $($_.Name) -> $dst" -ForegroundColor Green
    }
}

Write-Host "`nHoàn tất đồng bộ Plugins & Skills vào Antigravity!" -ForegroundColor Cyan
