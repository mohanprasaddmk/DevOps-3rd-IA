# Stage 1: The Builder Stage
FROM python:3.9-slim AS builder
WORKDIR /usr/src/app

COPY app/requirements.txt ./
RUN pip wheel --no-cache-dir --wheel-dir /usr/src/app/wheels -r requirements.txt

# Stage 2: The Final Stage
FROM python:3.9-slim
RUN addgroup --system nonroot && adduser --system --ingroup nonroot nonroot

WORKDIR /home/nonroot/app

COPY --from=builder /usr/src/app/wheels /wheels
RUN pip install --no-cache /wheels/*

COPY app/ ./

USER nonroot
EXPOSE 5000

# ✅ Correct entry point for main.py
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "main:app"]

