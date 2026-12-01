FROM python:3.12-slim

WORKDIR /app

# curl dipakai untuk health check
RUN apt-get update \
    && apt-get upgrade -y \
    && apt-get install -y --no-install-recommends curl \
    && rm -rf /var/lib/apt/lists/*

# Salin requirements dulu agar layer cache efisien
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .

# Jangan jalankan sebagai root
RUN useradd -u 1001 -m appuser
USER 1001

EXPOSE 8080
CMD ["gunicorn", "-b", "0.0.0.0:8080", "app:app"]

# update paket sistem
