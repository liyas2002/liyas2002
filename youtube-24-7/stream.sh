#!/bin/sh
set -eu

VIDEO_PATH="${VIDEO_PATH:-/media/video.mp4}"
RTMP_URL="${YOUTUBE_RTMP_URL:-rtmp://a.rtmp.youtube.com/live2}"

if [ -z "${YOUTUBE_STREAM_KEY:-}" ]; then
  echo "ERROR: Set YOUTUBE_STREAM_KEY in your server environment."
  exit 1
fi
if [ ! -f "$VIDEO_PATH" ]; then
  echo "ERROR: Video not found at $VIDEO_PATH. Mount your video to /media/video.mp4."
  exit 1
fi

while true; do
  echo "Starting 24/7 loop stream from $VIDEO_PATH"
  ffmpeg -hide_banner -loglevel info \
    -re -stream_loop -1 -i "$VIDEO_PATH" \
    -map 0:v:0 -map 0:a:0? \
    -c:v libx264 -preset veryfast -pix_fmt yuv420p \
    -r 30 -g 60 -b:v "${VIDEO_BITRATE:-4500k}" -maxrate "${VIDEO_BITRATE:-4500k}" -bufsize "${VIDEO_BUFSIZE:-9000k}" \
    -c:a aac -b:a "${AUDIO_BITRATE:-128k}" -ar 44100 \
    -f flv "${RTMP_URL%/}/${YOUTUBE_STREAM_KEY}" || true
  echo "FFmpeg stopped. Retrying in 5 seconds..."
  sleep 5
done
