FROM python:3.11-slim

WORKDIR /app

ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

COPY requirements-serve.txt .

RUN pip install --no-cache-dir --index-url https://download.pytorch.org/whl/cpu "torch>=2.3" \
    && pip install --no-cache-dir -r requirements-serve.txt \
    && pip install --no-cache-dir gdown

COPY app/ ./app/
COPY src/ ./src/

RUN mkdir -p /app/models \
    && python -c "import gdown; gdown.download(id='12Wtmp8aKPPS9odkqXlh7eZKEqiFGcrl0', output='/tmp/ticketrouter-model.zip', quiet=False)" \
    && python -c "import zipfile; z=zipfile.ZipFile('/tmp/ticketrouter-model.zip'); z.extractall('/app/models'); z.close()" \
    && rm /tmp/ticketrouter-model.zip

CMD ["sh", "-c", "uvicorn app.main:app --host 0.0.0.0 --port ${PORT:-8000}"]
