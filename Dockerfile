FROM python:3.12-slim

WORKDIR /app

COPY app/requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY app/ .

RUN useradd -m appuser && \
    mkdir -p /data && \
    chown -R appuser:appuser /app /data

USER appuser

ENV DATA_DIR=/data

EXPOSE 5000

CMD ["python", "app.py"]