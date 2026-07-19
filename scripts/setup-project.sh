#!/bin/bash
# Cloudflare Auto-Deploy Setup Script
# Uso: ./setup-project.sh <repo-url> <dominio>

set -e

REPO_URL=$1
DOMAIN=$2

if [ -z "$REPO_URL" ] || [ -z "$DOMAIN" ]; then
    echo "❌ Uso: $0 <repo-url> <dominio>"
    echo "   Ejemplo: $0 https://github.com/usuario/mi-proyecto mi-dominio.com"
    exit 1
fi

echo "🚀 Configurando auto-deploy para $REPO_URL"
echo "   Dominio: $DOMAIN"
echo ""

# 1. Extraer nombre del repo
REPO_NAME=$(basename "$REPO_URL" .git)
echo "📦 Nombre del proyecto: $REPO_NAME"

# 2. Verificar Wrangler
if ! command -v wrangler &> /dev/null; then
    echo "❌ Wrangler no está instalado"
    echo "   Ejecuta: npm install -g wrangler"
    exit 1
fi

# 3. Verificar login
echo "🔐 Verificando login en Cloudflare..."
if ! wrangler whoami &> /dev/null; then
    echo "❌ No estás logueado en Cloudflare"
    echo "   Ejecuta: wrangler login"
    exit 1
fi

# 4. Detectar framework
echo "🔍 Detectando framework..."
if [ -f "package.json" ]; then
    if grep -q "next" package.json; then
        FRAMEWORK="next"
        BUILD_CMD="npm run build"
        OUTPUT_DIR=".next"
    elif grep -q "react" package.json; then
        FRAMEWORK="react"
        BUILD_CMD="npm run build"
        OUTPUT_DIR="dist"
    elif grep -q "vue" package.json; then
        FRAMEWORK="vue"
        BUILD_CMD="npm run build"
        OUTPUT_DIR="dist"
    else
        FRAMEWORK="static"
        BUILD_CMD="npm run build"
        OUTPUT_DIR="dist"
    fi
else
    FRAMEWORK="static"
    BUILD_CMD=""
    OUTPUT_DIR="public"
fi

echo "   Framework detectado: $FRAMEWORK"
echo "   Build command: $BUILD_CMD"
echo "   Output directory: $OUTPUT_DIR"

# 5. Crear wrangler.toml
echo "📝 Creando wrangler.toml..."
cat > wrangler.toml << EOF
name = "$REPO_NAME"
compatibility_date = "$(date +%Y-%m-%d)"
main = "./worker/index.ts"
workers_dev = false
preview_urls = false

[assets]
directory = "./$OUTPUT_DIR"
binding = "ASSETS"
not_found_handling = "single-page-application"
EOF

# 6. Crear Worker básico
echo "🔧 Creando Worker..."
mkdir -p worker
cat > worker/index.ts << 'EOF'
export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    
    // API routes
    if (url.pathname.startsWith('/api/')) {
      return new Response(JSON.stringify({ status: 'ok' }), {
        headers: { 'Content-Type': 'application/json' }
      });
    }
    
    // Static assets
    return env.ASSETS.fetch(request);
  }
}
EOF

# 7. Crear package.json si no existe
if [ ! -f "package.json" ]; then
    echo "📦 Creando package.json..."
    cat > package.json << EOF
{
  "name": "$REPO_NAME",
  "version": "1.0.0",
  "scripts": {
    "dev": "vite",
    "build": "$BUILD_CMD",
    "deploy": "wrangler deploy",
    "deploy:preview": "wrangler versions upload"
  }
}
EOF
fi

# 8. Deploy inicial
echo "🚀 Desplegando..."
npm install
if [ -n "$BUILD_CMD" ]; then
    npm run build
fi
wrangler deploy

echo ""
echo "✅ ¡Configuración completada!"
echo ""
echo "📋 Próximos pasos:"
echo "   1. Sube el código a GitHub"
echo "   2. En Cloudflare Dashboard → Workers & Pages"
echo "   3. Conecta el repositorio de GitHub"
echo "   4. Configura el dominio: $DOMAIN"
echo ""
echo "🔗 Tu Worker está disponible en:"
echo "   https://$REPO_NAME.<tu-subdomain>.workers.dev"
