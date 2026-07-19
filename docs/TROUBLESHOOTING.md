# Troubleshooting: Auto-Deploy GitHub → Cloudflare

## 🔍 Problemas comunes

### 1. El build no se dispara

**Síntomas:**
- Haces push a GitHub pero Cloudflare no despliega

**Soluciones:**
1. Verificar webhook en GitHub:
   - Ve a tu repo → Settings → Webhooks
   - Deberías ver un webhook de Cloudflare
   - Verifica que esté activo (no en pausa)

2. Verificar configuración en Cloudflare:
   - Workers & Pages → tu proyecto → Settings → Builds
   - Asegúrate de que el branch sea `main`
   - Verifica que la integración esté activa

3. Re-trigger manual:
   - Workers & Pages → tu proyecto → Deployments
   - Haz clic en "Retry deployment"

---

### 2. El build falla

**Síntomas:**
- El build aparece como "failed" en Cloudflare

**Soluciones:**
1. Revisar logs del build:
   - Workers & Pages → tu proyecto → Deployments
   - Haz clic en el build fallido
   - Revisa el output del build

2. Probar build localmente:
   ```bash
   npm install
   npm run build
   ```

3. Verificar dependencias:
   ```bash
   npm audit
   npm outdated
   ```

4. Verificar Node.js version:
   - Cloudflare usa Node.js 18+ por defecto
   - Asegúrate de que tu proyecto sea compatible

---

### 3. El output directory es incorrecto

**Síntomas:**
- Build exitoso pero el sitio muestra 404 o contenido viejo

**Soluciones:**
1. Verificar wrangler.toml:
   ```toml
   [assets]
   directory = "./dist"  # O "./build", "./.next", etc.
   ```

2. Verificar qué genera tu build:
   ```bash
   npm run build
   ls -la dist/  # O el directorio que uses
   ```

3. Frameworks comunes:
   - React/Vue: `dist`
   - Next.js: `.next`
   - Astro: `dist`
   - Hugo: `public`

---

### 4. El Worker no responde

**Síntomas:**
- El Worker está desplegado pero no responde

**Soluciones:**
1. Verificar logs:
   ```bash
   wrangler tail mi-proyecto
   ```

2. Verificar el Worker:
   ```bash
   wrangler worker describe mi-proyecto
   ```

3. Re-desplegar:
   ```bash
   wrangler deploy
   ```

---

### 5. El dominio no funciona

**Síntomas:**
- El Worker funciona en workers.dev pero no en el dominio custom

**Soluciones:**
1. Verificar DNS:
   ```bash
   dig mi-dominio.com
   ```

2. Verificar en Cloudflare:
   - DNS → Records
   - Debería haber un registro para el Worker

3. Esperar propagación:
   - Los cambios de DNS pueden tardar hasta 24h
   - Normalmente son 5-10 minutos

---

### 6. Errores de CORS

**Síntomas:**
- La app funciona pero las API calls fallan

**Soluciones:**
1. Verificar headers CORS en el Worker:
   ```typescript
   return new Response(data, {
     headers: {
       'Access-Control-Allow-Origin': '*',
       'Access-Control-Allow-Methods': 'GET, POST, PUT, DELETE',
       'Access-Control-Allow-Headers': 'Content-Type',
     }
   });
   ```

2. Verificar rutas API en wrangler.toml:
   ```toml
   run_worker_first = [ "/api/*" ]
   ```

---

## 🆘 ¿Necesitas ayuda?

1. Revisa los logs en Cloudflare Dashboard
2. Busca en [Stack Overflow](https://stackoverflow.com/questions/tagged/cloudflare-workers)
3. Pregunta en la [comunidad de Cloudflare](https://community.cloudflare.com/)
4. Contacta a **Curie** (agente DevOps)
