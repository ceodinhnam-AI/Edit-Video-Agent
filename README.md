# Edit Video Agent

Repo đóng gói trọn bộ **Công cụ, Plugins, Skills, Biểu mẫu (Templates) và Scripts tự động hóa** để dựng & biên tập video bằng AI trên Windows (tương thích Antigravity Team 5 — `team-video-editing-motion`).

---

## 1. Cấu trúc Repo gồm những phần gì?

| Thư mục | Nội dung | Công dụng |
| :--- | :--- | :--- |
| **`plugins/`** | `team-video-editing-motion` | Plugin điều phối 4 subagent chuyên trách: `video-editor-ffmpeg`, `video-motion-coder`, `video-tutorial-producer`, `video-qa-verifier` và SOP Team 5. |
| **`skills/`** | 9 Skills Video AI | `ai-video-studio` (`:5186`), `create-and-edit-video`, `Edit_Video_THCN` (Template 02), `kinetic-reel`, `painted-animation`, `recordly-tutorial-ai`, `video-storytelling`, `cinematic-video-prompt`, `gsap-skills`. |
| **`templates/`** | Biểu mẫu chuẩn | `video_brief_template.md` (Phiếu đặt hàng video), `storyboard_template.csv` (Kịch bản phân cảnh), `thcn_short_config.json` (Thông số chuẩn Shorts/Reels THCN). |
| **`scripts/`** | Script vận hành | `check_env.ps1` (Kiểm tra môi trường), `setup_env.ps1` (Cài đặt thư viện còn thiếu), `sync_to_antigravity.ps1` (Đồng bộ sang máy mới). |
| **`tools/`** | Công cụ QA | `qa_video.py` (Kiểm định MP4 qua `ffprobe`, trích 3 frame PNG & kiểm tra encoding `utf-8-sig` cho `.srt`/`.csv`). |
| **`docs/`** | [QUY_TRINH_CAI_DAT_TUNG_BUOC.md](docs/QUY_TRINH_CAI_DAT_TUNG_BUOC.md) | Quy trình cài đặt chuẩn từng bước (Bước 1 → Bước 7) cho máy mới hoặc cài bổ sung. |
| **`output/`** | Thư mục xuất | Nơi lưu video `.mp4` thành phẩm và `qa_frames/` (đã được cấu hình `.gitignore` để không đẩy file media nặng lên Git). |

---

## 2. Hướng dẫn cách dùng

### Bước 1: Kiểm tra môi trường máy
Mở PowerShell tại thư mục `Edit Video Agent` và chạy:
```powershell
.\scripts\check_env.ps1
```

### Bước 2: Cài đặt các phần còn thiếu (chỉ làm 1 lần)
- Cài thư viện Python tự động (`auto-editor`, `edge-tts`, `pydub`, `moviepy`, `opencv-python`, `faster-whisper`):
  ```powershell
  .\scripts\setup_env.ps1
  ```
- Nếu muốn cài luôn **AI Video Studio** (Web Timeline `localhost:5186`, Whisper Sub, HyperFrames):
  ```powershell
  .\scripts\setup_env.ps1 -InstallStudio
  ```

### Bước 3: Chạy các luồng Edit Video phổ biến
1. **Mở AI Video Studio (Giao diện Web `:5186`):**
   ```cmd
   skills\ai-video-studio\studio.cmd
   ```
2. **Cắt khoảng lặng tự động (Podcast / Shorts):**
   ```powershell
   auto-editor input.mp4 --margin 0.2s -o output\clean.mp4
   ```
3. **Điền biểu mẫu đặt hàng cho AI Agent:**
   - Copy/điền `templates\video_brief_template.md` và `templates\storyboard_template.csv`, sau đó giao cho Agent thực thi theo đúng Skill (`Edit_Video_THCN`, `kinetic-reel`, `create-and-edit-video`, v.v.).
4. **Kiểm định QA trước khi bàn giao:**
   ```powershell
   python tools\qa_video.py --video output\clean.mp4 --text templates\storyboard_template.csv
   ```

### Bước 4: Mang Repo sang máy khác
Clone Repo về máy mới rồi chạy lệnh sau để nạp toàn bộ Plugins & Skills vào Antigravity:
```powershell
.\scripts\sync_to_antigravity.ps1
```

---

## 3. Hướng dẫn cài thêm Phần mềm, Engine & Add-ins mở rộng

### A. Cài thêm phần mềm & CLI hỗ trợ (Windows `winget` / `npm`)
Nếu bạn muốn mở rộng thêm khả năng xử lý ảnh, AI tự động trong Studio hoặc quản lý gói nhanh hơn:

- **ImageMagick** (xử lý ảnh, tạo chữ/hiệu ứng cho `moviepy` & script đồ họa):
  ```powershell
  winget install ImageMagick.ImageMagick -e
  ```
- **uv** (trình quản lý môi trường Python tốc độ cao):
  ```powershell
  powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
  ```
- **Claude Code CLI** (bật tính năng "AI dựng giúp", "Tạo style", "Tự lồng tiếng" ngay trong giao diện Web **AI Video Studio `:5186`**):
  ```powershell
  npm install -g @anthropic-ai/claude-code
  ```
- **FFmpeg / Node.js / Python** (trên máy mới chưa có):
  ```powershell
  winget install Gyan.FFmpeg OpenJS.NodeJS.LTS Python.Python.3.11 -e
  ```

### B. Cài thêm các Engine Motion & Edit chuyên sâu (tùy nhu cầu)
- **Manim** (dựng video giải thích toán học, sơ đồ, LaTeX kiểu 3Blue1Brown):
  ```powershell
  python -m pip install manim
  ```
- **Remotion** (dựng video Motion Graphics, Dashboard, bản đồ bằng React/TypeScript):
  ```powershell
  npx create-video@latest
  ```
- **Editly** (ghép video hàng loạt từ file JSON Spec + OpenGL Shaders):
  ```powershell
  npm install -g editly
  ```

### C. Cài thêm Plugins, Skills & Add-ins cho Agent
1. **Cài từ Antigravity Marketplace:**
   - Mở **Plugins Manager** trong Antigravity để tìm và cài thêm Plugin / MCP server (ví dụ: `canva`, `gdrive`, `chrome-devtools-plugin`...), hoặc yêu cầu Agent tìm giúp.
2. **Thêm Skill / Plugin tùy chỉnh vào Repo này:**
   - Đặt thư mục Skill mới (chứa file `SKILL.md`) vào `skills\<ten-skill>\` hoặc Plugin vào `plugins\<ten-plugin>\`.
   - Chạy lại lệnh đồng bộ để Agent nhận diện ngay:
     ```powershell
     .\scripts\sync_to_antigravity.ps1
     ```
   - Lưu lại phiên bản mới vào Git:
     ```powershell
     git add .
     git commit -m "feat: add new skill/plugin"
     ```
3. **Nâng cấp AI Video Studio lên bản mới nhất:**
   - Bấm đúp hoặc chạy `skills\ai-video-studio\update_from_upstream.cmd` (dữ liệu cá nhân tại `%USERPROFILE%\.ai-video-studio` được giữ nguyên).

### D. Tích hợp dịch vụ AI ngoài (TTS, Stock, Render Cloud)
- Nếu dùng thêm **OpenAI / ElevenLabs / Pexels / Pixabay**, bạn có thể cài thêm thư viện Python (`python -m pip install openai elevenlabs`) và lưu API Key vào biến môi trường Windows (`setx OPENAI_API_KEY "..."`) — **không lưu API key trực tiếp trong file của Repo** để tránh lộ khóa khi đẩy lên Git.

