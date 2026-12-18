# QUY TRÌNH CÀI ĐẶT TỪNG BƯỚC — EDIT VIDEO AGENT

> Tài liệu chuẩn hóa từng bước từ máy Windows trắng đến khi sẵn sàng **Edit Video tự động bằng AI**. Làm đúng thứ tự từ **Bước 1 → Bước 7**.

---

## Bước 1: Cài đặt Phần mềm & CLI nền tảng (Bắt buộc)

Mở **PowerShell** (Run as Administrator nếu cần) và cài bộ công cụ lõi qua `winget`:

```powershell
winget install Git.Git Gyan.FFmpeg OpenJS.NodeJS.LTS Python.Python.3.11 -e --accept-source-agreements --accept-package-agreements
```

- **Kiểm tra trình duyệt render:** Đảm bảo máy đã có **Google Chrome** hoặc **Microsoft Edge**.
- **Đóng và mở lại PowerShell** sau khi cài để Windows nhận diện `PATH` mới, rồi kiểm tra nhanh:
  ```powershell
  ffmpeg -version
  python --version
  node --version
  git --version
  ```

---

## Bước 2: Tải Repo & Kiểm tra hiện trạng máy

1. Mở PowerShell tại thư mục chứa Repo (ví dụ `d:\.AGENT-EDIT-VIDEO\Edit Video Agent`):
   ```powershell
   cd "d:\.AGENT-EDIT-VIDEO\Edit Video Agent"
   ```
2. Chạy script kiểm tra xem máy đang thiếu món nào:
   ```powershell
   .\scripts\check_env.ps1
   ```

---

## Bước 3: Cài đặt Thư viện Python AI & AI Video Studio (`:5186`) (Bắt buộc)

Chạy 1 lệnh duy nhất sau để cài đồng thời:
- Các thư viện Python (`auto-editor`, `edge-tts`, `pydub`, `moviepy`, `opencv-python`, `faster-whisper`)
- Môi trường `.venv` + `puppeteer-core` + dự án mẫu cho **AI Video Studio (`localhost:5186`)**

```powershell
.\scripts\setup_env.ps1 -InstallStudio
```

> **Lưu ý:** Lần đầu chạy mất khoảng 2–3 phút. Khi hoàn tất, ngoài Desktop và Start Menu sẽ xuất hiện lối tắt **AI Video Studio**.

---

## Bước 4: Đồng bộ Plugins & Skills vào Antigravity (Bắt buộc)

Nạp toàn bộ Plugin Team 5 (`team-video-editing-motion`) và 9 Skills Video AI từ Repo này vào cấu hình Antigravity (`%USERPROFILE%\.gemini\config\`):

```powershell
.\scripts\sync_to_antigravity.ps1
```

---

## Bước 5: Cài thêm Phần mềm, Engine & Add-ins mở rộng (Tùy chọn theo nhu cầu)

Chỉ cài các mục bạn cần dùng thêm:

1. **Claude Code CLI** *(để bật nút "AI dựng giúp", "Tạo style", "Tự lồng tiếng" ngay trong giao diện Web AI Video Studio)*:
   ```powershell
   npm install -g @anthropic-ai/claude-code
   ```
2. **ImageMagick** *(xử lý ảnh/chữ nâng cao cho `moviepy` và script đồ họa)*:
   ```powershell
   winget install ImageMagick.ImageMagick -e
   ```
3. **uv** *(quản lý môi trường Python tốc độ cao)*:
   ```powershell
   powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
   ```
4. **Engine Motion chuyên sâu:**
   - **Manim** (video toán học / khoa học): `python -m pip install manim`
   - **Remotion** (Motion Graphics React/TS): `npx create-video@latest`
   - **Editly** (ghép video hàng loạt từ JSON): `npm install -g editly`
5. **Add-ins / Plugins Antigravity khác:**
   - Mở **Plugins Manager** trong Antigravity để cài thêm Plugin/MCP (như `canva`, `gdrive`, `chrome-devtools-plugin`...).
   - Nếu có Skill/Plugin riêng muốn thêm vào Repo: chép vào `skills\<ten-skill>\` hoặc `plugins\<ten-plugin>\`, sau đó chạy lại `.\scripts\sync_to_antigravity.ps1`.

---

## Bước 6: Cấu hình API Key dịch vụ ngoài (Tùy chọn)

Nếu sử dụng OpenAI, ElevenLabs, Pexels hoặc Pixabay trong các script tự động, lưu API Key bằng biến môi trường Windows (tuyệt đối **không** ghi key trực tiếp vào file trong Repo):

```powershell
setx OPENAI_API_KEY "sk-..."
setx ELEVENLABS_API_KEY "..."
```

---

## Bước 7: Kiểm định nghiệm thu trước khi sử dụng (Bắt buộc)

Chạy đủ 3 lệnh kiểm tra sau để xác nhận toàn bộ hệ thống hoạt động chuẩn (`Exit code 0`):

```powershell
# 1. Kiểm tra lại toàn bộ CLI & thư viện Python
.\scripts\check_env.ps1

# 2. Kiểm tra auto-editor
auto-editor --version

# 3. Kiểm tra công cụ QA video & biểu mẫu
python tools\qa_video.py --text templates\storyboard_template.csv
```

Sau khi cả 3 bước đều báo **PASS / OK**, bấm đúp lối tắt **AI Video Studio** (hoặc chạy `skills\ai-video-studio\studio.cmd`) để bắt đầu edit video tại `http://localhost:5186`.
