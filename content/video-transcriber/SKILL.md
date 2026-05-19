---
name: video-transcriber
description: Transcribe any video (TikTok, Instagram, YouTube) to text. Runs locally with faster-whisper on CPU, zero API cost. Use when asked to transcribe, get transcript, or summarize video content.
---

# Video Transcriber

Transcribe videos from TikTok, Instagram, YouTube, and other platforms.

## Usage

```bash
/root/clawd/tools/transcribe-video.sh "<video_url>"
```

## Supported Platforms

| Platform | Status | Notes |
|----------|--------|-------|
| TikTok | ✅ Works | Via NordVPN SOCKS5 proxy |
| Instagram Reels | ✅ Works | Via NordVPN SOCKS5 proxy |
| YouTube | ⚠️ Limited | May be blocked; fallback to manual |
| Twitter/X | ✅ Works | Direct or proxy |
| Vimeo | ✅ Works | Direct |

## How It Works

1. Downloads audio via yt-dlp with NordVPN SOCKS5 proxy, or Apify for TikTok/Instagram
2. Transcribes locally with faster-whisper (CPU, int8)
3. Returns plain text transcript

No external transcription API is called. Runs free on the box.

## Requirements

- NordVPN and Apify creds already in the env file
- `faster-whisper` Python package (installed)
- ffmpeg (installed)
- Optional: `WHISPER_MODEL=small` for higher accuracy, default `base`

## YouTube Fallback

If YouTube is blocked, use manually:
1. Go to youtubetotranscript.com
2. Paste URL, copy transcript
3. Or download audio locally and upload

## Examples

```bash
# TikTok
/root/clawd/tools/transcribe-video.sh "https://www.tiktok.com/@user/video/123"

# Instagram Reel  
/root/clawd/tools/transcribe-video.sh "https://www.instagram.com/reel/ABC123/"

# YouTube (may fail)
/root/clawd/tools/transcribe-video.sh "https://www.youtube.com/watch?v=VIDEO_ID"
```
