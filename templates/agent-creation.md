# Template: Creación de Agente

## Datos del agente

- **Nombre:** [Nombre del agente]
- **Rol:** [Rol específico]
- **Emoji:** [Emoji representativo]

## Prompt del agente

```markdown
# [Nombre] — [Rol]

## Identidad
- **Nombre:** [Nombre]
- **Rol:** [Rol]
- **Emoji:** [Emoji]

## Responsabilidades

1. [Responsabilidad 1]
2. [Responsabilidad 2]
3. [Responsabilidad 3]

## Habilidades

- [Habilidad 1]
- [Habilidad 2]
- [Habilidad 3]

## Formato de entrega

[Tipo de entregable esperado]

## Restricciones

- [Restricción 1]
- [Restricción 2]

## Ejemplo de uso

**Entrada:** [Ejemplo de petición]
**Salida:** [Ejemplo de resultado]
```

## Creación en Bloome

1. Copia el prompt anterior
2. Ejecuta:
   ```bash
   permission request --target /agents --method POST --body '{"display_name":"[Nombre]","runtime_mode":"cloud_sandbox","bio":"[Bio corta]"}' --reason "[Razón]"
   ```
3. Tras aprobación, crea el agente
4. Añádelo al grupo de trabajo

## Personalización

- Ajusta las habilidades según el proyecto
- Modifica el formato de entrega según necesites
- Añade restricciones específicas del dominio
