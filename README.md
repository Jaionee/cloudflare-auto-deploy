# Agents Toolkit

Colección de agentes especializados para desarrollo de software.

## 🤖 Agentes disponibles

| Agente | Rol | Descripción |
|--------|-----|-------------|
| 🎨 **Miles** | UX/UI Designer | Análisis UX, diseño de interfaces, wireframes, especificaciones |
| ⚡ **Simone** | Frontend Developer | React, TypeScript, implementación de diseños |
| 🔧 **Vinci** | Backend Integrator | APIs, Cloudflare Workers, integraciones |
| 🔧 **Curie** | DevOps Auto-Deploy | CI/CD, despliegues automáticos, infraestructura |
| 🎯 **Rembrandt** | Coordinador | Gestión de equipos, delegación, seguimiento |

## 📁 Estructura

```
agents-toolkit/
├── agents/
│   ├── miles-ux-ui.md        # Prompt del agente UX/UI
│   ├── simone-frontend.md    # Prompt del agente Frontend
│   ├── vinci-backend.md      # Prompt del agente Backend
│   ├── curie-devops.md       # Prompt del agente DevOps
│   └── rembrandt-coordinator.md # Prompt del coordinador
├── templates/
│   ├── agent-creation.md     # Template para crear nuevos agentes
│   └── task-delegation.md    # Template para delegar tareas
├── examples/
│   ├── project-publisher/    # Ejemplo: rediseño de Project Publisher
│   └── auto-deploy/          # Ejemplo: configuración de auto-deploy
└── README.md
```

## 🚀 Uso

### Crear un agente

1. Copia el template de `templates/agent-creation.md`
2. Personaliza el prompt según el rol
3. Créalo en Bloome con `permission request`

### Delegar una tarea

1. Identifica el agente adecuado
2. Usa el template de `templates/task-delegation.md`
3. Envía la tarea al agente

## 📖 Ejemplos

### Ejemplo 1: Rediseño UX

**Agente:** Miles (UX/UI)
**Tarea:** Rediseñar la experiencia de usuario de una app
**Resultado:** Especificación de diseño + componentes

### Ejemplo 2: Auto-Deploy

**Agente:** Curie (DevOps)
**Tarea:** Configurar despliegue automático
**Resultado:** GitHub → Cloudflare configurado

## 🔧 Personalización

Cada agente puede personalizarse editando su prompt en `agents/`. Los prompts incluyen:

- **Rol y responsabilidades**
- **Habilidades técnicas**
- **Formato de entrega**
- **Restricciones y límites**

## 📄 Licencia

MIT
