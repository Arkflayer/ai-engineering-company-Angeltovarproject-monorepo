# =============================================================================
#  TrackFlow  —  Backend  (FastAPI + Python)
#  Basado en Python oficial Alpine para imagen ligera.
#  Build:  docker build -f services/Dockerfile -t trackflow-api .
# =============================================================================
FROM python:3.14-slim AS base

# ------------------------------------------------------------------
#  Sistema
# ------------------------------------------------------------------
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    && rm -rf /var/lib/apt/lists/*

# ------------------------------------------------------------------
#  uv  (gestor de paquetes ultra-rápido)
# ------------------------------------------------------------------
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

WORKDIR /app

# ------------------------------------------------------------------
#  Dependencias desde requirements.txt
# ------------------------------------------------------------------
COPY services/api/requirements.txt ./
RUN uv pip install -r requirements.txt --system && \
    uv cache clean

# ------------------------------------------------------------------
#  Código
# ------------------------------------------------------------------
COPY services/api/ .

# ------------------------------------------------------------------
#  Puerto
# ------------------------------------------------------------------
EXPOSE 8000

# ------------------------------------------------------------------
#  Arranque por defecto (desarrollo con --reload)
# ------------------------------------------------------------------
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000", "--reload"]