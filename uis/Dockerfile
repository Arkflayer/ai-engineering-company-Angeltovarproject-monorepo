# =============================================================================
#  TrackFlow  —  Interfaces  (Website + Backoffice)
#  Basado en Node Alpine para imagen ligera.
#  Build:  docker build -f uis/Dockerfile -t trackflow-ui .
# =============================================================================
FROM node:20-alpine AS base

# ------------------------------------------------------------------
#  pnpm (necesario para backoffice)
# ------------------------------------------------------------------
RUN npm install -g pnpm@latest && npm cache clean --force

WORKDIR /app

# ------------------------------------------------------------------
#  Website  (Next.js 16.3.6  —  npm)
# ------------------------------------------------------------------
COPY uis/website/package.json uis/website/package-lock.json ./website/
RUN cd website && npm ci --no-audit --no-fund 2>/dev/null || npm ci

# ------------------------------------------------------------------
#  Backoffice  (Next.js 16.4.5  —  pnpm)
# ------------------------------------------------------------------
COPY uis/backoffice/package.json uis/backoffice/pnpm-lock.yaml ./backoffice/
RUN cd backoffice && pnpm install --frozen-lockfile --no-optional

# ------------------------------------------------------------------
#  Código fuente  (se monta como volumen en desarrollo)
# ------------------------------------------------------------------
COPY uis/website/ ./website/
COPY uis/backoffice/ ./backoffice/

# ------------------------------------------------------------------
#  Script de arranque
# ------------------------------------------------------------------
COPY uis/start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 3000 3001

CMD ["/start.sh"]