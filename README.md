# Cloudflare Auto-Deploy

Configuración automática de despliegues desde GitHub a Cloudflare Workers.

## 🚀 Qué hace

Este repositorio contiene las herramientas y documentación para configurar despliegues automáticos:
- **Push a `main`** → Deploy automático a Cloudflare
- **Dominio custom** → Configuración DNS automática
- **Build automático** → Detecta framework y configura build

## 📋 Requisitos

- Cuenta en [Cloudflare](https://dash.cloudflare.com)
- Repositorio en [GitHub](https://github.com)
- Node.js 18+ instalado
- Wrangler CLI (`npm install -g wrangler`)

## 🛠️ Configuración rápida

### 1. Login en Cloudflare

```bash
wrangler login
```

### 2. Configurar un proyecto

```bash
./scripts/setup-project.sh <repo-url> <dominio>
```

Ejemplo:
```bash
./scripts/setup-project.sh https://github.com/usuario/mi-proyecto mi-dominio.com
```

### 3. Verificar que funciona

```bash
./scripts/verify-deploy.sh <worker-name>
```

## 📁 Estructura

```
cloudflare-auto-deploy/
├── scripts/
│   ├── setup-project.sh      # Configura un proyecto nuevo
│   ├── verify-deploy.sh      # Verifica que el deploy funciona
│   └── create-worker.sh      # Crea un Worker en Cloudflare
├── templates/
│   ├── wrangler.toml          # Template para wrangler.toml
│   └── .github/workflows/     # GitHub Actions (opcional)
├── docs/
│   ├── GUIA_COMPLETA.md       # Guía paso a paso
│   └── TROUBLESHOOTING.md     # Solución de problemas
└── README.md
```

## 🤖 Uso con agentes

Este repositorio está diseñado para ser usado por agentes DevOps como **Curie**.

El agente puede:
1. Leer la documentación
2. Ejecutar los scripts
3. Configurar proyectos automáticamente
4. Resolver problemas comunes

## 📖 Documentación

- [Guía completa](docs/GUIA_COMPLETA.md)
- [Troubleshooting](docs/TROUBLESHOOTING.md)

## 📄 Licencia

MIT
