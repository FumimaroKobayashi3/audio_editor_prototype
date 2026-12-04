
FROM node:20-alpine AS frontend-builder
WORKDIR /app/front
COPY front/package*.json ./
RUN npm ci
COPY front/ ./
RUN npm run build


FROM python:3.13-slim

RUN apt-get update && \
    apt-get install -y --no-install-recommends ffmpeg && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY back/requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

COPY back/ ./back/
COPY --from=frontend-builder /app/front/dist ./front/dist


RUN mkdir -p /app/back/bin && \
    ln -s /usr/bin/ffmpeg /app/back/bin/ffmpeg.exe && \
    ln -s /usr/bin/ffprobe /app/back/bin/ffprobe.exe

WORKDIR /app/back
EXPOSE 8000

CMD ["uvicorn", "main:var_app", "--host", "0.0.0.0", "--port", "8000"]