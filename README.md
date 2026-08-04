Online Video Downloader (yt-dlp + ffmpeg)

A simple, interactive Bash script that downloads videos or audio from most online platforms using yt-dlp and ffmpeg.
No technical experience required — follow the steps and you’ll be downloading content in minutes.

Features

Download from most websites supported by yt-dlp
(YouTube, TikTok, Instagram, Facebook, Vimeo, Twitter/X, many more)

Download single videos or entire playlists/collections

Choose your preferred quality:

Best available

1080p

720p

Audio-only (MP3)

Choose where the files are saved

Automatically creates folders for playlists

Automatically numbers playlist videos (01, 02, 03…)

Built-in error handling

Sends a Windows desktop notification when complete (optional)

Browser cookie support
Passes cookies from your browser to yt-dlp, bypassing YouTube anti-bot checks and 429 errors.

Requirements

Make sure you have the following installed. If you do not, follow the steps below.

1. yt-dlp

Install using pip (recommended):

pip install yt-dlp


Or download the standalone binary:

curl -L https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp -o yt-dlp
chmod +x yt-dlp

2. ffmpeg

Required for merging video + audio and converting MP3.

Windows users (recommended):

Download from: https://www.gyan.dev/ffmpeg/builds/

Extract the folder

Add the bin folder to your system PATH

Linux:

sudo apt install ffmpeg


macOS (Homebrew):

brew install ffmpeg

3. Bash Shell

Linux/macOS: already installed

Windows: use Git Bash, WSL, or Cygwin

Windows Notification Support (Optional)

If you want desktop notifications:

Install the PowerShell module:

Install-Module -Name BurntToast


If you skip this step, the script still works — you just won’t get notifications.

How to Use the Downloader
Step 1 — Download the Script

Save the file as:

online-downloader.sh

Step 2 — Make It Executable

Linux/macOS:

chmod +x online-downloader.sh


Windows + Git Bash:

chmod +x online-downloader.sh

Step 3 — Run It
./online-downloader.sh

Step 3a — Browser Cookies (recommended for YouTube)
When prompted, choose to use cookies from your browser. Select your browser (Chrome, Firefox, Edge, Brave, Opera, or Chromium). yt-dlp will extract session cookies and include them with requests, which prevents 429 "Too Many Requests" and "Sign in to confirm you are not a bot" errors on YouTube.

Step 4 — Follow the On-Screen Prompts

Enter URL
Paste any video or playlist link supported by yt-dlp.

Choose type:

Playlist

Single video

Choose format:

Best available

1080p

720p

Audio only (MP3)

Choose save folder
Press Enter to use the default: ~/Downloads

The script begins downloading.

When finished, it will show a message — and optionally send a Windows notification.

Example: Download a TikTok Video

Run the script:

./online-downloader.sh


Enter:

https://www.tiktok.com/@someuser/video/123456789


Choose:

Single

Best available

Default Downloads folder

Done.

Troubleshooting
“Command not found: yt-dlp”

You did not install yt-dlp or it is not in your PATH.

“ffmpeg not found”

Install ffmpeg or add it to your PATH.

Video downloads but has no sound

The site may block separate audio/video tracks.
Choose Best available or 720p instead of 1080p.

Playlist downloads only one video

You selected Single instead of Playlist.
Rerun and choose Playlist.

Supported Platforms

yt-dlp supports hundreds of websites including:

YouTube

TikTok

Instagram

Facebook

Twitter/X

Reddit

Vimeo

SoundCloud

Many more
Full list: https://github.com/yt-dlp/yt-dlp