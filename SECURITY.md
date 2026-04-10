# Security Policy

## Sensitive Files (DO NOT COMMIT)

The following files contain secrets and **MUST NEVER** be committed to this repository:

- `.env` - Environment variables (local)
- `.env.production` - Production environment variables
- `credentials.json` - Service account credentials
- `*.pem`, `*.key` - SSH/TLS private keys
- `secrets/` - Any secrets directory

These files are already excluded in `.gitignore`.

## Required Configuration

For local development, copy the example files and fill in your values:

```bash
# Backend
cp backend/.env.example backend/.env

# AI Service
cp ai_service/.env.example ai_service/.env

# Mobile App
cp mobile_app/.env.example mobile_app/.env
```

## Database Credentials

If using PostgreSQL in production:
- Use strong, unique passwords
- Rotate credentials periodically
- Never commit real credentials to the repository

## API Keys & External Services

- MinIO/S3 storage access keys
- JWT secret keys (change in production)
- Database passwords

All must be set via environment variables, never hardcoded.

## Docker Security

In production:
1. Don't run containers as root when possible
2. Use read-only file systems where applicable
3. Keep Docker images updated
4. Don't expose unnecessary ports

## Reporting Security Issues

If you discover a security vulnerability, please open an issue with tag "security".