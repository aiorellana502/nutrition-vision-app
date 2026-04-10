# Skill Registry

Este archivo registra todas las skills disponibles para este proyecto.

## Skills del Sistema (opencode)

| Skill | Descripción |
|-------|-------------|
| `sdd-init` | Inicializa contexto SDD en el proyecto |
| `sdd-explore` | Investiga ideas antes de cambios |
| `sdd-propose` | Crea proposals de cambio |
| `sdd-spec` | Escribe especificaciones |
| `sdd-design` | Crea diseño técnico |
| `sdd-tasks` | Descompone en tareas |
| `sdd-apply` | Implementa tareas |
| `sdd-verify` | Verifica implementación vs specs |
| `sdd-archive` | Archiva cambios completados |
| `skill-creator` | Crea nuevas skills |
| `react-doctor` | Revisa código React |
| `vercel-react-best-practices` | Best practices para React/Next.js |
| `frontend-design` | Diseño de interfaces |
| `web-design-guidelines` | Guidelines de UI web |
| `postgresql-table-design` | Diseño de esquemas PostgreSQL |
| `data-science-expert` | Data science y analytics |
| `logistics-expert` | Supply chain y logística |
| `wms-module` | Módulos WMS para NestJS |
| `go-testing` | Testing en Go |
| `inventory-demand-planning` | Forecasting y demand planning |

## Skills de Datos (Agents)

| Skill | Descripción |
|-------|-------------|
| `xlsx` | Manipulación de archivos Excel |
| `pptx` | Creación y edición de presentaciones |
| `pdf` | Manipulación de PDFs |
| `docx` | Creación y edición de documentos Word |
| `canvas-design` | Diseño gráfico |

---

## Cómo Usar

### SDD Workflow (para features grandes)
```
/sdd-new [nombre]      → Crear nuevo cambio
/sdd-explore [tema]    → Investigar idea
/sdd-ff [nombre]      → Flujo rápido: proposal → spec → design → tasks
/sdd-apply [nombre]   → Implementar
/sdd-verify [nombre]  → Verificar
/sdd-archive [nombre] → Archivar
```

### Preguntas y Tareas Simples
Simplemente preguntame o describí lo que necesitás.

---

## Convenciones del Proyecto

- **Stack**: Django + FastAPI + Flutter
- **Testing**: pytest (backend/AI), flutter test (mobile)
- **Docker**: Compose para servicios locales
- **Patrones**: Clean Architecture, SDD para features complejos
