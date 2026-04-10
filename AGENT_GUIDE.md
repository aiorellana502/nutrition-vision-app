# 🤖 Guía de Trabajo con el Agente AI

Este documento te ayuda a interactuar efectivamente con el agente AI en este proyecto.

## 📋 Comandos Principales

### Iniciar una Nueva Funcionalidad
```
/sdd-new [nombre-del-cambio]
```
Ejemplo: `/sdd-new agregar-historial-nutricional`

### Continuar un Cambio Existente
```
/sdd-continue [nombre-del-cambio]
```

### Exploración e Investigación
```
/sdd-explore [tema]
```
Investiga ideas antes de comprometerte a un cambio.

### Flujo Rápido (Proposal → Spec → Design → Tasks)
```
/sdd-ff [nombre-del-cambio]
```

---

## 🎯 Patrones de Trabajo

### 1. Preguntas Simples
Si tenés una duda técnica, simplemente preguntame. Ejemplos:
- "¿Cómo funciona la autenticación en el backend?"
- "¿Qué endpoints tiene el AI service?"

### 2. Tareas Pequeñas
Delegame tareas específicas:
- "Crear un endpoint para obtener métricas del usuario"
- "Agregar tests para el servicio de análisis"

### 3. Funcionalidades Grandes
Para features substantiales, usá SDD:
- "Quiero agregar tracking de agua"
- "Necesito implementar notificaciones push"

---

## 📁 Estructura del Proyecto

```
nutrition-vision-app/
├── backend/           # Django API
│   ├── apps/
│   │   ├── users/     # Gestión de usuarios
│   │   ├── meals/     # Tracking de comidas
│   │   ├── nutrition/# Datos nutricionales
│   │   └── analysis/ # Jobs de análisis AI
│   └── core/          # Mixins, utils, excepciones
├── ai_service/        # FastAPI ML service
│   └── app/
│       ├── pipeline/  # image_quality → classification → nutrition_mapping
│       ├── routers/   # Endpoints API
│       └── services/  # Lógica de negocio
└── mobile_app/        # Flutter app
    └── lib/
        ├── core/      # Utils, validators
        └── shared/   # Widgets comunes
```

---

## 🧪 Comandos de Testing

### Backend
```bash
cd backend && pytest                           # todos los tests
cd backend && pytest apps/users/tests/         # tests de una app
cd backend && pytest --cov=. --cov-report=html # con coverage
```

### AI Service
```bash
cd ai_service && pytest                        # todos los tests
cd ai_service && pytest -v                     # con verbose
```

### Mobile
```bash
cd mobile_app && flutter test
cd mobile_app && flutter analyze
```

---

## 🔧 Iniciar Servicios

### Con Docker
```bash
docker-compose up -d
```

### Servicios Individuales
```bash
# Backend
cd backend && python manage.py runserver

# AI Service  
cd ai_service && uvicorn main:app --reload --port 8001

# Mobile
cd mobile_app && flutter run
```

---

## 📌 Convenciones de Código

### Python
- Imports absolutos: `from apps.users.models import User`
- Type hints obligatorios
- Tests con pytest + factory-boy

### Flutter
- Riverpod para estado
- GoRouter para navegación
- Clean Architecture por módulos

---

## 🆘 Necesitás Ayuda con...

| Tema | Qué hacer |
|------|-----------|
| Agregar feature | `/sdd-new [nombre]` |
| Investigar algo | `/sdd-explore [tema]` |
| Bug o fix | Describí el problema y lo resolvemos |
| Testing | Decime qué querés testear |
| Revisar código | Pedime code review |

---

## ⚡ Tips

1. **Sé específico**: "Agregar endpoint para X" es mejor que "hacer algo con la API"
2. **Mencioná el contexto**: "En el backend" o "en el AI service" ayuda
3. **Para cambios grandes**: Usá SDD para mantener todo documentado
4. **Para bugs**: Incluí el error exacto o el comportamiento observado

¿Listo para trabajar? ¡Dale, arrancamos! 🚀
