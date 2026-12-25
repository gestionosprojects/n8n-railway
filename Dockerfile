FROM alpine:latest AS downloader
RUN apk add --no-cache wget xz
RUN wget -O /tmp/ffmpeg.tar.xz https://johnvansickle.com/ffmpeg/releases/ffmpeg-release-amd64-static.tar.xz && \
    tar xf /tmp/ffmpeg.tar.xz -C /tmp && \
    mv /tmp/ffmpeg-*-static/ffmpeg /usr/local/bin/ffmpeg && \
    mv /tmp/ffmpeg-*-static/ffprobe /usr/local/bin/ffprobe

FROM n8nio/n8n:2.50.20@sha256:3c9a1d50887db9e6b4ba90cc68528c92ec0bf13527be0ad9ef3220434e456899
USER root
COPY --from=downloader /usr/local/bin/ffmpeg /usr/local/bin/ffmpeg
COPY --from=downloader /usr/local/bin/ffprobe /usr/local/bin/ffprobe
RUN chmod +x /usr/local/bin/ffmpeg /usr/local/bin/ffprobe
RUN mkdir -p /data/ffmpeg && chown node:node /data/ffmpeg
USER node
