FROM python:3.12-slim

RUN apt-get update && apt-get install -y --no-install-recommends git clang \
    && pip install --no-cache-dir git+https://github.com/tinygrad/tinygrad.git \
    && apt-get purge -y --auto-remove git \
    && rm -rf /var/lib/apt/lists/*

ENV DEV=AMD

ENTRYPOINT ["python3", "-m", "tinygrad.llm"]
