"""QA hậu kỳ độc lập cho video MP4 và file phụ đề/kịch bản (.srt / .csv)."""

import argparse
import json
import os
import subprocess
import sys
from pathlib import Path


def check_ffprobe(video_path: Path) -> dict:
    """Chạy ffprobe kiểm tra stream video, audio, FPS, độ phân giải và thời lượng."""
    cmd = [
        "ffprobe",
        "-v", "error",
        "-show_format",
        "-show_streams",
        "-of", "json",
        str(video_path),
    ]
    res = subprocess.run(cmd, capture_output=True, text=True, check=False)
    if res.returncode != 0:
        raise RuntimeError(f"ffprobe failed: {res.stderr.strip()}")
    data = json.loads(res.stdout)
    streams = data.get("streams", [])
    v_streams = [s for s in streams if s.get("codec_type") == "video"]
    a_streams = [s for s in streams if s.get("codec_type") == "audio"]
    fmt = data.get("format", {})

    summary = {
        "file": str(video_path),
        "duration_sec": round(float(fmt.get("duration", 0)), 2),
        "size_mb": round(int(fmt.get("size", 0)) / (1024 * 1024), 2),
        "has_video": len(v_streams) > 0,
        "has_audio": len(a_streams) > 0,
        "resolution": (
            f"{v_streams[0].get('width')}x{v_streams[0].get('height')}"
            if v_streams else "N/A"
        ),
        "fps": v_streams[0].get("r_frame_rate", "N/A") if v_streams else "N/A",
        "video_codec": v_streams[0].get("codec_name", "N/A") if v_streams else "N/A",
        "audio_codec": a_streams[0].get("codec_name", "N/A") if a_streams else "N/A",
    }
    return summary


def extract_frames(video_path: Path, out_dir: Path, duration: float) -> list[str]:
    """Trích 3 frame PNG (10%, 50%, 90% thời lượng) để kiểm tra trực quan."""
    out_dir.mkdir(parents=True, exist_ok=True)
    points = [max(0.1, duration * p) for p in (0.1, 0.5, 0.9)] if duration > 0.5 else [0.0]
    saved = []
    for idx, ts in enumerate(points, start=1):
        out_png = out_dir / f"qa_frame_{idx}.png"
        cmd = [
            "ffmpeg", "-y",
            "-ss", f"{ts:.2f}",
            "-i", str(video_path),
            "-frames:v", "1",
            str(out_png),
        ]
        res = subprocess.run(cmd, capture_output=True, text=True, check=False)
        if res.returncode == 0 and out_png.exists():
            saved.append(str(out_png))
    return saved


def check_text_utf8_sig(file_path: Path) -> dict:
    """Kiểm tra file .srt hoặc .csv có chuẩn UTF-8 BOM (utf-8-sig) và không rỗng."""
    raw = file_path.read_bytes()
    has_bom = raw.startswith(b"\xef\xbb\xbf")
    text = raw.decode("utf-8-sig", errors="replace")
    lines = [ln for ln in text.splitlines() if ln.strip()]
    return {
        "file": str(file_path),
        "has_utf8_bom": has_bom,
        "non_empty_lines": len(lines),
    }


def main() -> int:
    parser = argparse.ArgumentParser(description="QA kiểm định video MP4 & phụ đề/CSV.")
    parser.add_argument("--video", type=str, help="Đường dẫn file MP4 cần kiểm tra")
    parser.add_argument("--frames-dir", type=str, default="output/qa_frames", help="Thư mục lưu frame PNG")
    parser.add_argument("--text", type=str, help="Đường dẫn file .srt hoặc .csv cần kiểm tra encoding")
    args = parser.parse_args()

    if not args.video and not args.text:
        parser.print_help()
        return 1

    ok = True
    if args.video:
        vp = Path(args.video)
        if not vp.exists():
            print(f"[FAIL] Không tìm thấy video: {vp}", file=sys.stderr)
            return 1
        info = check_ffprobe(vp)
        print("=== VIDEO QA (FFPROBE) ===")
        print(json.dumps(info, ensure_ascii=False, indent=2))
        if not info["has_video"] or info["duration_sec"] <= 0:
            ok = False
        frames = extract_frames(vp, Path(args.frames_dir), info["duration_sec"])
        print(f"Extracted QA frames ({len(frames)}): {frames}")

    if args.text:
        tp = Path(args.text)
        if not tp.exists():
            print(f"[FAIL] Không tìm thấy file text: {tp}", file=sys.stderr)
            return 1
        tinfo = check_text_utf8_sig(tp)
        print("=== TEXT / SUBTITLE QA ===")
        print(json.dumps(tinfo, ensure_ascii=False, indent=2))
        if tinfo["non_empty_lines"] == 0:
            ok = False

    return 0 if ok else 2


if __name__ == "__main__":
    sys.exit(main())
