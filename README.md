# Nutrition Vision App

AI-powered nutrition tracking application with computer vision-based food analysis.

## Architecture

### Backend (Django)
- **Django 4.2.9** with Django REST Framework
- **PostgreSQL** database
- **Redis** for caching and Celery
- **Celery** for async task processing
- **MinIO** for object storage (S3-compatible)
- **JWT** authentication

### AI Service (FastAPI)
- **FastAPI 0.109.0** for high-performance API
- **Pydantic v2** for data validation
- Modular pipeline architecture
- Mock implementations ready for real model integration

### Mobile App (Flutter)
- **Flutter** with Dart null-safety
- **Clean Architecture** with feature-based modules
- **Riverpod** for state management
- **GoRouter** for navigation
- **Dio** for HTTP requests

## Getting Started

### Prerequisites
- Docker & Docker Compose
- Flutter SDK (for mobile development)
- Python 3.11+ (for local backend development)

### Quick Start

1. **Clone the repository**
```bash
git clone <repository-url>
cd nutrition-vision-app
```

2. **Start backend services**
```bash
# Copy environment file
cp .env.example .env

# Start all services
docker-compose up -d

# Run migrations
docker-compose exec backend python manage.py migrate

# Create superuser
docker-compose exec backend python manage.py createsuperuser
```

3. **Start mobile app**
```bash
cd mobile_app

# Install dependencies
flutter pub get

# Generate code
flutter pub run build_runner build --delete-conflicting-outputs

# Run app
flutter run
```

### Services URLs

- **Backend API**: http://localhost:8000
- **AI Service**: http://localhost:8001
- **MinIO Console**: http://localhost:9001 (admin/admin)
- **Django Admin**: http://localhost:8000/admin

### API Documentation

- **Swagger UI**: http://localhost:8000/api/docs/
- **ReDoc**: http://localhost:8000/api/schema/

## Project Structure

nutrition-vision-app/
├── backend/          # Django REST API
├── ai_service/       # FastAPI AI service
├── mobile_app/       # Flutter mobile app
└── docker-compose.yml

## Development

### Backend Development

```bash
cd backend
pip install -r requirements.txt
python manage.py runserver
```

### Run Tests

```bash
# Backend
docker-compose exec backend pytest

# AI Service
docker-compose exec ai_service pytest

# Flutter
cd mobile_app
flutter test
```

### Code Generation (Flutter)

```bash
cd mobile_app
flutter pub run build_runner watch
```

## Next Steps

### AI Model Integration

The AI service is designed with a modular pipeline. To integrate real models:

1. **Image Quality Check**: Replace mock with blur detection (OpenCV Laplacian)
2. **Segmentation**: Integrate Detectron2 or YOLO
3. **Classification**: Use EfficientNet or ViT fine-tuned on food datasets
4. **Portion Estimation**: Implement depth estimation models
5. **Nutrition Mapping**: Connect to USDA API or custom database

See integration notes in each pipeline stage file.

### Production Deployment

- Configure production settings in `backend/config/settings/production.py`
- Set up proper secrets management
- Configure CDN for static files
- Set up monitoring (Sentry, CloudWatch, etc.)
- Configure auto-scaling for Celery workers

## License

This project is private and confidential.