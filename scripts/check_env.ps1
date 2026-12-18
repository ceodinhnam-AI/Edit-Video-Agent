<#
.SYNOPSIS
    Kiểm tra nhanh môi trường Edit Video AI trên máy Windows.
#>
$ErrorActionPreference = 'SilentlyContinue'

Write-Host "=== 1. KIỂM TRA CLI CƠ BẢN ===" -ForegroundColor Cyan
$missingCore = 0
foreach ($cmd in @('ffmpeg', 'ffprobe', 'python', 'node', 'npm', 'git', 'auto-editor', 'manim')) {
    $found = Get-Command $cmd
    if ($found) {
        Write-Host "[OK]   $cmd -> $($found.Source)" -ForegroundColor Green
    } else {
        Write-Host "[MISS] $cmd" -ForegroundColor Yellow
        if ($cmd -in @('ffmpeg', 'ffprobe', 'python', 'node')) { $missingCore++ }
    }
}

Write-Host "`n=== 2. KIỂM TRA THƯ VIỆN PYTHON ===" -ForegroundColor Cyan
@'
import importlib.util
pkgs = ["faster_whisper", "moviepy", "pydub", "cv2", "PIL", "numpy", "edge_tts", "auto_editor", "yt_dlp", "requests"]
for p in pkgs:
    status = "[OK]  " if importlib.util.find_spec(p) else "[MISS]"
    print(f"{status} {p}")
'@ | python -

Write-Host "`n=== 3. KIỂM TRA AI VIDEO STUDIO (:5186) ===" -ForegroundColor Cyan
$avsDir = Join-Path $PSScriptRoot "..\skills\ai-video-studio"
$avsGlobal = "$env:USERPROFILE\.gemini\config\skills\ai-video-studio"
$avsTarget = if (Test-Path $avsGlobal) { $avsGlobal } else { $avsDir }
Write-Host "AI Video Studio path : $avsTarget"
Write-Host "scripts\.venv        : $(Test-Path (Join-Path $avsTarget 'scripts\.venv\Scripts\python.exe'))"
Write-Host "scripts\node_modules : $(Test-Path (Join-Path $avsTarget 'scripts\node_modules'))"
$p5186 = Get-NetTCPConnection -LocalPort 5186 -State Listen
Write-Host "Port 5186 listening  : $([bool]$p5186)"

if ($missingCore -gt 0) {
    Write-Host "`n[FAIL] Thiếu $missingCore công cụ lõi (ffmpeg/python/node)." -ForegroundColor Red
    exit 1
}
Write-Host "`n[PASS] Môi trường lõi đã sẵn sàng!" -ForegroundColor Green
exit 0
