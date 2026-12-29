FROM python:3.11-slim

WORKDIR /app

ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

COPY requirements-serve.txt .

RUN pip install --no-cache-dir --index-url https://download.pytorch.org/whl/cpu 'torch>=2.3' && pip install --no-cache-dir -r requirements-serve.txt

COPY app/ ./app/
COPY src/ ./src/
COPY models/ ./models/

CMD ["sh", "-c", "uvicorn app.main:app --host 0.0.0.0 --port ${PORT:-8000}"]
