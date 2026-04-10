$base = "nutrition-vision-app"

# Crear carpetas
$dirs = @(
"$base",
"$base/backend",
"$base/backend/config/settings",
"$base/backend/apps/users/tests",
"$base/backend/apps/users/migrations",
"$base/backend/apps/meals/tests",
"$base/backend/apps/meals/migrations",
"$base/backend/apps/analysis/tests",
"$base/backend/apps/analysis/migrations",
"$base/backend/apps/nutrition/tests",
"$base/backend/apps/nutrition/migrations",
"$base/backend/core",

"$base/ai_service/app/routers",
"$base/ai_service/app/schemas",
"$base/ai_service/app/services",
"$base/ai_service/app/pipeline",
"$base/ai_service/app/utils",
"$base/ai_service/tests",

"$base/mobile_app/android",
"$base/mobile_app/ios",
"$base/mobile_app/lib/core/config",
"$base/mobile_app/lib/core/theme",
"$base/mobile_app/lib/core/network",
"$base/mobile_app/lib/core/storage",
"$base/mobile_app/lib/core/router",
"$base/mobile_app/lib/core/utils",
"$base/mobile_app/lib/shared/widgets",
"$base/mobile_app/lib/shared/models",

"$base/mobile_app/lib/features/auth/data/models",
"$base/mobile_app/lib/features/auth/data/datasources",
"$base/mobile_app/lib/features/auth/data/repositories",
"$base/mobile_app/lib/features/auth/domain/entities",
"$base/mobile_app/lib/features/auth/domain/repositories",
"$base/mobile_app/lib/features/auth/presentation/providers",
"$base/mobile_app/lib/features/auth/presentation/screens",
"$base/mobile_app/lib/features/auth/presentation/widgets",

"$base/mobile_app/lib/features/home/presentation/screens",
"$base/mobile_app/lib/features/home/presentation/widgets",

"$base/mobile_app/lib/features/capture/data/models",
"$base/mobile_app/lib/features/capture/data/datasources",
"$base/mobile_app/lib/features/capture/data/repositories",
"$base/mobile_app/lib/features/capture/domain/entities",
"$base/mobile_app/lib/features/capture/domain/repositories",
"$base/mobile_app/lib/features/capture/presentation/providers",
"$base/mobile_app/lib/features/capture/presentation/screens",
"$base/mobile_app/lib/features/capture/presentation/widgets",

"$base/mobile_app/lib/features/analysis/data/models",
"$base/mobile_app/lib/features/analysis/data/datasources",
"$base/mobile_app/lib/features/analysis/data/repositories",
"$base/mobile_app/lib/features/analysis/domain/entities",
"$base/mobile_app/lib/features/analysis/domain/repositories",
"$base/mobile_app/lib/features/analysis/presentation/providers",
"$base/mobile_app/lib/features/analysis/presentation/screens",
"$base/mobile_app/lib/features/analysis/presentation/widgets",

"$base/mobile_app/lib/features/meals/data/models",
"$base/mobile_app/lib/features/meals/data/datasources",
"$base/mobile_app/lib/features/meals/data/repositories",
"$base/mobile_app/lib/features/meals/domain/entities",
"$base/mobile_app/lib/features/meals/domain/repositories",
"$base/mobile_app/lib/features/meals/presentation/providers",
"$base/mobile_app/lib/features/meals/presentation/screens",
"$base/mobile_app/lib/features/meals/presentation/widgets",

"$base/mobile_app/lib/features/profile/data/models",
"$base/mobile_app/lib/features/profile/data/datasources",
"$base/mobile_app/lib/features/profile/data/repositories",
"$base/mobile_app/lib/features/profile/domain/entities",
"$base/mobile_app/lib/features/profile/domain/repositories",
"$base/mobile_app/lib/features/profile/presentation/providers",
"$base/mobile_app/lib/features/profile/presentation/screens",
"$base/mobile_app/lib/features/profile/presentation/widgets",

"$base/mobile_app/test/features/auth/data/repositories",
"$base/mobile_app/test/features/auth/presentation/screens",
"$base/mobile_app/test/features/meals/data/repositories"
)

foreach ($dir in $dirs) {
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
}

# Función para crear archivos
function New-File($path) {
    New-Item -ItemType File -Force -Path $path | Out-Null
}

# Archivos root
New-File "$base/docker-compose.yml"
New-File "$base/.env.example"
New-File "$base/README.md"

# Backend archivos base
New-File "$base/backend/Dockerfile"
New-File "$base/backend/.env.example"
New-File "$base/backend/requirements.txt"
New-File "$base/backend/manage.py"
New-File "$base/backend/pytest.ini"
New-File "$base/backend/conftest.py"

# Config
New-File "$base/backend/config/__init__.py"
New-File "$base/backend/config/settings/__init__.py"
New-File "$base/backend/config/settings/base.py"
New-File "$base/backend/config/settings/development.py"
New-File "$base/backend/config/settings/production.py"
New-File "$base/backend/config/settings/test.py"
New-File "$base/backend/config/urls.py"
New-File "$base/backend/config/wsgi.py"
New-File "$base/backend/config/asgi.py"

# Core
New-File "$base/backend/core/__init__.py"
New-File "$base/backend/core/storage.py"
New-File "$base/backend/core/exceptions.py"
New-File "$base/backend/core/mixins.py"
New-File "$base/backend/core/utils.py"

# Apps helper
function Create-AppFiles($appPath, $extraFiles) {
    $common = @("models.py","serializers.py","views.py","urls.py","admin.py")
    foreach ($file in $common + $extraFiles) {
        New-File "$appPath/$file"
    }
    New-File "$appPath/__init__.py"
    New-File "$appPath/migrations/__init__.py"
}

Create-AppFiles "$base/backend/apps/users" @("permissions.py","managers.py")
Create-AppFiles "$base/backend/apps/meals" @("permissions.py","services.py","enums.py")
Create-AppFiles "$base/backend/apps/analysis" @("services.py","tasks.py","enums.py","ai_client.py")
Create-AppFiles "$base/backend/apps/nutrition" @("services.py")

# AI Service
New-File "$base/ai_service/Dockerfile"
New-File "$base/ai_service/.env.example"
New-File "$base/ai_service/requirements.txt"
New-File "$base/ai_service/main.py"
New-File "$base/ai_service/pytest.ini"
New-File "$base/ai_service/conftest.py"

# Mobile base
New-File "$base/mobile_app/lib/main.dart"
New-File "$base/mobile_app/lib/app.dart"
New-File "$base/mobile_app/pubspec.yaml"
New-File "$base/mobile_app/pubspec.lock"
New-File "$base/mobile_app/analysis_options.yaml"

Write-Host "✅ Proyecto creado correctamente 🚀"
