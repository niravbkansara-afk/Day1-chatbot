ARG PYTHON_IMAGE=python:3.12-alpine3.25
FROM ${PYTHON_IMAGE} AS builder

WORKDIR /install
COPY requirements.txt .
RUN python -m pip install --no-cache-dir --only-binary=:all: --no-binary=watchdog \
    --prefix=/install/packages -r requirements.txt

FROM ${PYTHON_IMAGE}

RUN apk upgrade --no-cache \
    && apk add --no-cache libgcc libstdc++ \
    && addgroup -S appuser \
    && adduser -S -D -G appuser appuser

WORKDIR /app

COPY --from=builder /install/packages /usr/local
COPY --chown=appuser:appuser app.py llm_client.py ./

USER appuser

EXPOSE 8501

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:8501/_stcore/health', timeout=3)"

CMD ["streamlit", "run", "app.py", "--server.port=8501", "--server.address=0.0.0.0"]
