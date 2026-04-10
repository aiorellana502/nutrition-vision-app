# AGENTS.md - Agentic Coding Guidelines

This file provides context and guidelines for AI agents operating in this repository.

## Project Overview

Nutrition Vision App is a nutrition tracking system with 3 main components:
- **backend**: Django REST API (port 8000)
- **ai_service**: FastAPI AI service (port 8001)  
- **mobile_app**: Flutter mobile application

## Build Commands

### Backend (Django)
```bash
pip install -r backend/requirements.txt
cd backend && python manage.py migrate
cd backend && python manage.py runserver

# Tests
cd backend && pytest                                 # all tests
cd backend && pytest apps/users/tests/test_models.py  # single file
cd backend && pytest apps/users/tests/test_models.py::test_user_creation  # single function
cd backend && pytest --cov=. --cov-report=html       # with coverage
cd backend && pytest apps/meals/                     # specific app
```

### AI Service (FastAPI)
```bash
pip install -r ai_service/requirements.txt
cd ai_service && uvicorn main:app --reload --port 8001

# Tests
cd ai_service && pytest
cd ai_service && pytest tests/test_validators.py
cd ai_service && pytest tests/test_validators.py::test_validate_image_size
cd ai_service && pytest -v  # async support
```

### Mobile App (Flutter)
```bash
cd mobile_app && flutter pub get
cd mobile_app && flutter run
cd mobile_app && flutter analyze
cd mobile_app && flutter test
```

## Code Style Guidelines

### Python (Backend & AI Service)

#### Imports
- Use absolute imports: `from apps.users.models import User`
- Group: stdlib → third-party → local, sort alphabetically

```python
import uuid
from datetime import date

from django.db import models
from rest_framework import serializers

from apps.users.models import User
from core.mixins import UUIDMixin
```

#### Naming
- Classes: `PascalCase` (e.g., `UserProfile`)
- Functions/methods: `snake_case` (e.g., `calculate_bmr`)
- Constants: `UPPER_SNAKE_CASE` (e.g., `MAX_IMAGE_SIZE`)
- Private methods: prefix with `_` (e.g., `_internal_method`)
- Django models: singular (`UserProfile`, not `UserProfiles`)
- Model fields: descriptive `snake_case`

#### Types
- Use type hints for function signatures and return types
- Use Pydantic for configuration/validation (AI service)
- Use Django model fields with proper choices

```python
def calculate_tdee(self) -> Optional[float]:
    bmr = self.calculate_bmr()
    if bmr is None:
        return None
    return bmr * self.activity_multiplier
```

#### Django Models
- Always inherit from `UUIDMixin`, `TimestampMixin`
- Use `SoftDeleteMixin` for soft-delete models
- Define `Meta` with `db_table`, `ordering`, `verbose_name`
- Use `__str__` for human-readable representation

```python
class Meal(UUIDMixin, TimestampMixin, SoftDeleteMixin):
    class Meta:
        db_table = 'meals'
        ordering = ['-meal_date', '-meal_time']
```

#### Error Handling
- Use Django's built-in exceptions (`NotFound`, `ValidationError`)
- Custom exceptions in `core/exceptions.py`
- Log errors with appropriate level (`logger.error`, `logger.exception`)

```python
from rest_framework.exceptions import NotFound

try:
    user = User.objects.get(pk=user_id)
except User.DoesNotExist:
    raise NotFound("User not found")
```

#### API Views
- Use ViewSets for CRUD operations
- Use serializers for validation/transformation
- Implement permission classes for authorization

### FastAPI (AI Service)

#### Structure
```
app/
├── config.py      # Settings (Pydantic)
├── main.py        # FastAPI app entry
├── routers/       # API route handlers
├── services/      # Business logic
└── utils/         # Helpers
```

#### Async Patterns
- Use `async def` for endpoint handlers
- Use `await` for I/O operations
- Use `@pytest.mark.asyncio` for async tests

```python
@app.post("/analyze")
async def analyze_image(image: UploadFile):
    result = await process_image(image)
    return result
```

#### Configuration
- All settings via Pydantic `BaseSettings`
- Environment variables with `.env` file

### Testing Guidelines
- Use `tests/` directory per app
- Name files: `test_*.py`
- Use descriptive test names: `test_user_can_create_meal`
- Use `conftest.py` for shared fixtures
- Use `factory-boy` for Django models

```python
@pytest.fixture
def user(db):
    return UserFactory(email="test@example.com")

def test_user_created(user):
    assert user.email == "test@example.com"
```

## Architecture Notes

### Django Patterns
- **Mixins**: `UUIDMixin`, `TimestampMixin`, `SoftDeleteMixin` in `core/mixins.py`
- **Managers**: Custom managers for querysets (`apps/users/managers.py`)
- **Services**: Business logic in `services.py` per app
- **Tasks**: Celery tasks in `tasks.py` per app

### File Organization
```
backend/
├── apps/
│   ├── analysis/   # AI analysis jobs
│   ├── meals/      # Meal tracking
│   ├── nutrition/  # Nutrition data
│   └── users/      # User management
├── core/           # Shared utilities
└── config/         # Django settings
```

### Environment Variables
- Copy `.env.example` to `.env` for each service
- Never commit secrets
- Use environment-specific settings in `config/settings/`

## Common Workflows

### Docker
```bash
docker-compose up -d
docker-compose logs -f backend
docker-compose exec backend pytest
```

### Database
```bash
cd backend && python manage.py makemigrations
cd backend && python manage.py migrate
```
