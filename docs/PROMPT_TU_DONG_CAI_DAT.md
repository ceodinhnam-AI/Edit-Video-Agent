# PROMPT TỰ ĐỘNG CÀI ĐẶT — EDIT VIDEO AGENT

> Copy toàn bộ nội dung trong khung dưới đây và dán cho AI Agent ở máy mới (hoặc workspace chứa Repo `Edit Video Agent`) để AI tự động cài đặt từ A–Z.

```text
Hãy tự động kiểm tra và cài đặt trọn bộ môi trường "Edit Video Agent" trên máy Windows này theo đúng quy trình sau (không nhờ tôi làm thủ công bước nào có thể script hóa):

1. Xác định thư mục Repo "Edit Video Agent" trong workspace hiện tại (hoặc tại đường dẫn tôi cung cấp).
2. Kiểm tra các công cụ lõi: `git`, `ffmpeg`, `ffprobe`, `python` (3.10+), `node` (18+), `npm`, và trình duyệt Google Chrome hoặc Microsoft Edge.
   - Nếu thiếu công cụ nào, tự động cài bằng `winget install ... -e --silent --accept-source-agreements --accept-package-agreements` và cập nhật lại biến PATH trong phiên PowerShell.
3. Chạy `.\scripts\setup_env.ps1 -InstallStudio` để tự động cài:
   - Thư viện Python: `auto-editor`, `edge-tts`, `pydub`, `moviepy`, `opencv-python`, `faster-whisper`.
   - Bộ AI Video Studio (`localhost:5186`): `.venv`, `puppeteer-core`, dự án mẫu `%USERPROFILE%\.ai-video-studio` và lối tắt Desktop.
   - Nếu gặp lỗi cú pháp PowerShell ở dòng kiểm tra `node -p` trong `skills\ai-video-studio\install.ps1`, tự sửa thành `node -p "process.versions.node.split('.')[0]"` rồi chạy lại.
4. Chạy `.\scripts\sync_to_antigravity.ps1` để đồng bộ toàn bộ Plugins và 9 Skills Video AI vào `%USERPROFILE%\.gemini\config\`.
5. (Tùy chọn — bỏ qua nếu tôi không yêu cầu thêm): Cài thêm phần mềm/Add-ins mở rộng nếu tôi ghi chú bên dưới:
   - [ ] Claude Code CLI (`npm install -g @anthropic-ai/claude-code`)
   - [ ] ImageMagick (`winget install ImageMagick.ImageMagick -e`)
   - [ ] uv (`irm https://astral.sh/uv/install.ps1 | iex`)
   - [ ] Manim (`python -m pip install manim`) / Editly (`npm install -g editly`)
6. Chạy kiểm định nghiệm thu cuối cùng:
   - `.\scripts\check_env.ps1` (phải đạt `[PASS]` và Exit code 0)
   - `auto-editor --version`
   - `python tools\qa_video.py --text templates\storyboard_template.csv` (phải đạt Exit code 0)
7. Báo cáo kết quả từng món đã cài, đường dẫn lối tắt AI Video Studio, và xác nhận mọi kiểm tra đạt Exit code 0.
```
