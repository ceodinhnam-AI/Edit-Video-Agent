<#
.SYNOPSIS
    Cài đặt tự động các công cụ & thư viện Python còn thiếu cho Edit Video Agent.
.PARAMETER InstallStudio
    Thêm cờ -InstallStudio để chạy luôn bộ cài AI Video Studio (scripts\.venv + puppeteer-core).
#>
param(
    [switch]$InstallStudio
)
$ErrorActionPreference = 'Stop'

Write-Host ">>> 1. Cài đặt thư viện Python Video/Audio/TTS..." -ForegroundColor Cyan
python -m pip install --upgrade pip
python -m pip install auto-editor edge-tts pydub moviepy opencv-python faster-whisper

if ($InstallStudio) {
    Write-Host "`n>>> 2. Cài đặt AI Video Studio..." -ForegroundColor Cyan
    $studioInstaller = Join-Path $PSScriptRoot "..\skills\ai-video-studio\install.ps1"
    if (Test-Path $studioInstaller) {
        powershell -ExecutionPolicy Bypass -File $studioInstaller -Yes
    } else {
        Write-Warning "Không tìm thấy $studioInstaller"
    }
}

Write-Host "`n>>> Hoàn tất cài đặt! Chạy .\scripts\check_env.ps1 để kiểm tra lại." -ForegroundColor Green
