# Guía Completa: Auto-Deploy GitHub → Cloudflare

## 📋 Índice

1. [Primeros pasos](#primeros-pasos)
2. [Configurar un proyecto](#configurar-un-proyecto)
3. [Activar auto-deploy](#activar-auto-deploy)
4. [Configurar dominio](#configurar-dominio)
5. [Verificar que funciona](#verificar-que-funciona)
6. [Solución de problemas](#solución-de-problemas)

---

## Primeros pasos

### Requisitos

- Cuenta en [Cloudflare](https://dash.cloudflare.com)
- Repositorio en [GitHub](https://github.com)
- Node.js 18+ instalado
- Wrangler CLI instalado

### Instalar Wrangler

```bash
npm install -g wrangler
```

### Login en Cloudflare

```bash
wrangler login
```

---

## Configurar un proyecto

### Opción 1: Script automático

```bash
./scripts/setup-project.sh https://github.com/usuario/mi-proyecto mi-dominio.com
```

### Opción 2: Manual

#### 1. Crear wrangler.toml

```toml
name = "mi-proyecto"
compatibility_date = "2024-01-01"
main = "./worker/index.ts"
workers_dev = false
preview_urls = false

[assets]
directory = "./dist"
binding = "ASSETS"
not_found_handling = "single-page-application"
run_worker_first = [ "/api/*" ]
```

#### 2. Crear Worker

```typescript
// worker/index.ts
export default {
  async fetch(request, env) {
    return env.ASSETS.fetch(request);
  }
}
```

#### 3. Desplegar

```bash
wrangler deploy
```

---

## Activar auto-deploy

### En Cloudflare Dashboard

1. Ve a **Workers & Pages**
2. Selecciona tu proyecto
3. Ve a **Settings** → **Builds**
4. Conecta tu repositorio de GitHub
5. Configura:
   - **Repository:** tu-repo
   - **Branch:** main
   - **Build command:** npm run build
   - **Output directory:** dist

### Verificar webhook

1. Ve a tu repo en GitHub
2. **Settings** → **Webhooks**
3. Deberías ver un webhook de Cloudflare
4. Verifica que esté activo

---

## Configurar dominio

### En Cloudflare Dashboard

1. Ve a **Workers & Pages**
2. Selecciona tu proyecto
3. **Settings** → **Triggers** → **Custom Domains**
4. Añade tu dominio
5. Sigue las instrucciones de DNS

### Verificar DNS

```bash
dig mi-dominio.com
```

Debería apuntar a Cloudflare.

---

## Verificar que funciona

### Test manual

1. Haz un push a main
2. Ve a Cloudflare Dashboard → Workers & Pages
3. Verifica que se dispare un build
4. Comprueba que el sitio se actualice

### Script de verificación

```bash
./scripts/verify-deploy.sh mi-proyecto
```

---

## Solución de problemas

### El build no se dispara

1. Verifica el webhook en GitHub
2. Revisa los logs en Cloudflare
3. Asegúrate de que el branch es correcto

### El build falla

1. Revisa los logs del build en Cloudflare
2. Prueba el build localmente: `npm run build`
3. Verifica que las dependencias estén instaladas

### El sitio no carga

1. Verifica que el Worker esté desplegado
2. Revisa los logs: `wrangler tail mi-proyecto`
3. Comprueba que el output directory es correcto

---

## 📚 Recursos

- [Documentación de Cloudflare Workers](https://developers.cloudflare.com/workers/)
- [Documentación de Wrangler](https://developers.cloudflare.com/workers/wrangler/)
- [GitHub Actions para Cloudflare](https://developers.cloudflare.com/workers/wrangler/ci-cd/)
