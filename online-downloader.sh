#!/bin/bash
# Interactive Online Video Downloader using yt-dlp + ffmpeg
# Supports:
# - Any video site supported by yt-dlp (YouTube, TikTok, Instagram, Facebook, Vimeo, etc.)
# - Single video or full playlist/collection
# - Video quality selection (Best, 1080p, 720p) or Audio-only (MP3)
# - Custom save directory
# - Creates folders for playlists and auto-numbers items
# - Optional Windows notifications

# === Function: Send Windows notification ===
notify() {
    msg="$1"
    powershell.exe -Command "New-BurntToastNotification -Text 'Downloader', '$msg'" 2>/dev/null \
        || echo "[Notification] $msg"
}

# === Ask for URL ===
read -p "Enter video or playlist URL: " URL
if [[ -z "$URL" ]]; then
    echo "❌ No URL provided. Exiting."
    exit 1
fi

# === Ask type (playlist/single) ===
echo "Choose download type:"
select TYPE in "Playlist/Collection" "Single Video"; do
    case $TYPE in
        "Playlist/Collection" ) IS_PLAYLIST=true; break;;
        "Single Video" ) IS_PLAYLIST=false; break;;
    esac
done

# === Ask quality (video/audio) ===
echo "Choose format:"
select FORMAT in "Best available" "1080p" "720p" "Audio only (MP3)"; do
    case $FORMAT in
        "Best available" ) YT_FORMAT="bestvideo+bestaudio/best"; EXT="mp4"; AUDIO_ONLY=false; break;;
        "1080p" ) YT_FORMAT="bestvideo[height<=1080]+bestaudio/best[height<=1080]"; EXT="mp4"; AUDIO_ONLY=false; break;;
        "720p" ) YT_FORMAT="bestvideo[height<=720]+bestaudio/best[height<=720]"; EXT="mp4"; AUDIO_ONLY=false; break;;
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
    --embed-subs --sub-langs "en.*"
    --download-archive "$OUTPUT_DIR/downloaded.txt"
    -o "$TEMPLATE"
)

# Audio-only mode
if [ "$AUDIO_ONLY" = true ]; then
    YT_OPTIONS+=( --extract-audio --audio-format mp3 )
fi

# Single video mode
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
