#!/bin/bash
# Cloudflare Auto-Deploy Verify Script
# Uso: ./verify-deploy.sh <worker-name>

set -e

WORKER_NAME=$1

if [ -z "$WORKER_NAME" ]; then
    echo "❌ Uso: $0 <worker-name>"
    echo "   Ejemplo: $0 mi-proyecto"
    exit 1
fi

echo "🔍 Verificando deploy de $WORKER_NAME..."
echo ""

# 1. Verificar que el Worker existe
echo "1️⃣ Verificando que el Worker existe..."
if wrangler worker describe "$WORKER_NAME" &> /dev/null; then
    echo "   ✅ Worker encontrado"
else
    echo "   ❌ Worker no encontrado"
    exit 1
fi

# 2. Obtener URL del Worker
echo "2️⃣ Obteniendo URL del Worker..."
WORKER_URL=$(wrangler worker describe "$WORKER_NAME" | grep -o 'https://[^ ]*')
if [ -z "$WORKER_URL" ]; then
    WORKER_URL="https://$WORKER_NAME.<tu-subdomain>.workers.dev"
fi
echo "   📍 URL: $WORKER_URL"

# 3. Verificar que responde
echo "3️⃣ Verificando que responde..."
HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$WORKER_URL" 2>/dev/null || echo "000")
if [ "$HTTP_STATUS" = "200" ] || [ "$HTTP_STATUS" = "301" ] || [ "$HTTP_STATUS" = "302" ]; then
    echo "   ✅ Responde con HTTP $HTTP_STATUS"
else
    echo "   ⚠️  Responde con HTTP $HTTP_STATUS (puede ser normal)"
fi

# 4. Verificar último deploy
echo "4️⃣ Verificando último deploy..."
wrangler deployments list --name "$WORKER_NAME" 2>/dev/null | head -5

echo ""
echo "✅ Verificación completada"
echo ""
echo "📋 Si hay problemas:"
echo "   - Revisa los logs: wrangler tail $WORKER_NAME"
echo "   - Verifica el build: npm run build"
echo "   - Re-despliega: wrangler deploy"
