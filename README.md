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
