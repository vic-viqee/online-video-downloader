#!/bin/bash
# Simplified Online Video Downloader using yt-dlp + ffmpeg
# Supports:
# - Any video site supported by yt-dlp
# - Single video or full playlist/collection (auto-detected)
# - Video quality selection (Best, 720p) or Audio-only (MP3)
# - Custom save directory
# - Uses Android player client to avoid YouTube signature issues
# - Optional cookie support (if needed)

# === Function: Send Windows notification ===
notify() {
    msg="$1"
    powershell.exe -Command "New-BurntToastNotification -Text 'Downloader', '$msg'" 2>/dev/null \
        || echo "[Notification] $msg"
}

# === Ask for URL or use first argument ===
if [ -n "$1" ]; then
    URL="$1"
else
    read -p "Enter video or playlist URL: " URL
fi
if [[ -z "$URL" ]]; then
    echo "❌ No URL provided. Exiting."
    exit 1
fi

# === Auto-detect playlist: treat as single if URL contains a video ID ===
if echo "$URL" | grep -qE 'youtu\.be/|[?&]v='; then
    IS_PLAYLIST=false
else
    # Assume it's a playlist URL (e.g., youtube.com/playlist?list=...)
    IS_PLAYLIST=true
fi

# === Ask quality (video/audio) ===
echo ""
echo "Choose format:"
select FORMAT in "Best available" "720p video" "Audio only (MP3)"; do
    case $FORMAT in
        "Best available" ) YT_FORMAT="bestvideo+bestaudio/best"; EXT="mp4"; AUDIO_ONLY=false; break;;
        "720p video" ) YT_FORMAT="bestvideo[height<=720]+bestaudio/best[height<=720]"; EXT="mp4"; AUDIO_ONLY=false; break;;
        "Audio only (MP3)" ) YT_FORMAT="bestaudio/best"; EXT="mp3"; AUDIO_ONLY=true; break;;
    esac
done

# === Ask save location ===
read -p "Enter save directory (default: ~/Downloads): " OUTPUT_DIR
OUTPUT_DIR=${OUTPUT_DIR:-"$HOME/Downloads"}
mkdir -p "$OUTPUT_DIR"

# === Build output template ===
if [ "$IS_PLAYLIST" = true ]; then
    # Add playlist index with leading zeros
    TEMPLATE="$OUTPUT_DIR/%(playlist_title)s/%(playlist_index)02d - %(title)s.%(ext)s"
else
    TEMPLATE="$OUTPUT_DIR/%(title)s.%(ext)s"
fi

# === Build yt-dlp options ===
YT_OPTIONS=(
    -f "$YT_FORMAT"
    --merge-output-format mp4
    --download-archive "$OUTPUT_DIR/downloaded.txt"
    -o "$TEMPLATE"
    # Use Android player client to avoid signature problems
    --extractor-args "youtube:player_client=android"
)

# Audio-only mode
if [ "$AUDIO_ONLY" = true ]; then
    YT_OPTIONS+=( --extract-audio --audio-format mp3 )
fi

# Single video mode (if not playlist, yt-dlp defaults to single; but we add --no-playlist to be safe)
if [ "$IS_PLAYLIST" = false ]; then
    YT_OPTIONS+=( --no-playlist )
fi

# === Run yt-dlp with error handling ===
echo "⬇️ Starting download..."
if yt-dlp "${YT_OPTIONS[@]}" "$URL"; then
    notify "Download finished!"
    echo "✅ Download finished!"
else
    notify "Download failed!"
    echo "❌ Download failed!"
fi