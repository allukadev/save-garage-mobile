# Dockerfile — Python 3.11 / Save Garage hosted web service (Render, Hugging Face Spaces, Koyeb, Fly.io)
FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    SAVEGARAGE_HOSTED=1 \
    SAVEGARAGE_NO_BROWSER=1 \
    SAVEGARAGE_HOST=0.0.0.0 \
    SAVEGARAGE_DATA=/tmp/savegarage-data \
    PORT=7860

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY engine ./engine
COPY ui ./ui
COPY vendor ./vendor
COPY assets ./assets
COPY LICENSE NOTICE CREDITS.md ./

RUN mkdir -p /tmp/savegarage-data && chmod 777 /tmp/savegarage-data

EXPOSE 7860

CMD ["python", "engine/main.py", "--no-browser"]
