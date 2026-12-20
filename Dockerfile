FROM python:3.12-alpine

ENV TZ=Asia/Shanghai \
    PYTHONUNBUFFERED=1 \
    YSP_DATA_DIR=/app/data \
    NODE_OPTIONS=--max-old-space-size=128

RUN apk add --no-cache nodejs ffmpeg tzdata ca-certificates \
 && cp /usr/share/zoneinfo/Asia/Shanghai /etc/localtime \
 && echo "Asia/Shanghai" > /etc/timezone \
 && mkdir -p /app /app/data

WORKDIR /app
COPY ysp-live-v20261125.py /app/ysp-live-v20261125.py
COPY ysp-engine.js /app/ysp-engine.js
COPY check_v20261125_startup.py /app/check_v20261125_startup.py
COPY providers /app/providers
COPY logos /app/logos
RUN ln -sf /app/ysp-live-v20261125.py /app/ysp-live.py

EXPOSE 8767
CMD ["sh", "-c", "mkdir -p /app/data; exec python3 /app/ysp-live-v20261125.py ${PORT:-8767} --cache-mb 48"]
