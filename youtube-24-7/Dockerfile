FROM linuxserver/ffmpeg:latest
WORKDIR /app
COPY stream.sh /app/stream.sh
RUN chmod +x /app/stream.sh
ENTRYPOINT ["/app/stream.sh"]
