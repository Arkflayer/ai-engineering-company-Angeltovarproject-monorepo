#!/bin/sh
# =============================================================================
#  TrackFlow  —  Arranque de interfaces
#  Lanzar:  Website (Next.js :3000)  +  Backoffice (Next.js :3001)
#           con recarga en caliente (hot reload) para desarrollo.
# =============================================================================
set -eu

echo "🚀  TrackFlow UI  —  Iniciando servidores de desarrollo ..."
echo ""

# ── Website (puerto 3000) ──────────────────────────────────────────────────
echo "📦  Website    → http://0.0.0.0:3000"
cd /app/website
npx next dev --hostname 0.0.0.0 -p 3000 &
WEBSITE_PID=$!
echo "     PID: $WEBSITE_PID"

# ── Backoffice (puerto 3001) ────────────────────────────────────────────────
echo "📋  Backoffice  → http://0.0.0.0:3001"
cd /app/backoffice
# pnpm exec NO añade -- extra, los args van directo a next
pnpm exec next dev --hostname 0.0.0.0 -p 3001 &
BACKOFFICE_PID=$!
echo "     PID: $BACKOFFICE_PID"

# ── Trap de shutdown graceful ─────────────────────────────────────────────
trap 'echo ""; echo "⏳  Parando servidores ..."; kill $WEBSITE_PID $BACKOFFICE_PID 2>/dev/null; exit' INT TERM

# ── Esperar a que cualquiera de los dos termine ──────────────────────────
wait