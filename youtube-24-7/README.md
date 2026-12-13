# YouTube 24/7 Video Loop Stream

This runs one video continuously to a YouTube Live stream. FFmpeg loops the video forever and Docker restarts the process/container if it exits.

## Requirements

- An always-on Linux VPS/server (not a normal GitHub Actions workflow; hosted Actions jobs are not intended for permanent streaming).
- Docker Engine and Docker Compose plugin.
- A video file you own or have permission to stream.
- A YouTube channel with Live streaming enabled.

## Setup on the VPS

1. Clone this repository and enter `youtube-24-7`:

   ```bash
   git clone https://github.com/liyas2002/liyas2002.git
   cd liyas2002/youtube-24-7
   ```

2. Create the media folder and upload your video to `media/video.mp4` (SFTP/scp is recommended for large files):

   ```bash
   mkdir -p media
   ```

3. Create the private environment file and add your YouTube stream key. Do not commit or share this file:

   ```bash
   cp .env.example .env
   nano .env
   ```

4. Start the stream:

   ```bash
   docker compose up -d --build
   ```

5. View logs:

   ```bash
   docker compose logs -f
   ```

6. Stop the stream:

   ```bash
   docker compose down
   ```

## Notes

- In YouTube Studio, create/schedule a Live stream and use the primary stream key. Keep the stream key private.
- The stream starts when the container starts. Check YouTube Studio to confirm the incoming stream and go live if your event is not configured for automatic start.
- The video loops continuously. If FFmpeg exits, the script retries after five seconds; Docker also restarts the container after a failure.
- This re-encodes to H.264/AAC at 30 fps. Change `VIDEO_BITRATE` in `.env` to suit your server upload bandwidth and video quality.
- Keep the VPS running and ensure it has enough sustained upload bandwidth. A 4.5 Mbps video stream needs roughly 5 Mbps or more stable upstream bandwidth.
- Only stream content you own or are licensed to broadcast. YouTube may stop streams for policy or copyright issues.
