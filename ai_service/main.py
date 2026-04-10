from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from app.routers import health, analysis
from app.config import settings
from app.utils.logging import setup_logging
import logging

setup_logging()
logger = logging.getLogger(__name__)

app = FastAPI(
    title="Nutrition Vision AI Service",
    description="AI-powered food detection and nutrition analysis",
    version="1.0.0"
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

app.include_router(health.router, tags=["Health"])
app.include_router(analysis.router, prefix="/api/v1", tags=["Analysis"])


@app.on_event("startup")
async def startup_event():
    logger.info(f"Starting AI Service - Environment: {settings.ENVIRONMENT}")
    logger.info(f"Model Version: {settings.MODEL_VERSION}")
    logger.info(f"Use Mock Models: {settings.USE_MOCK_MODELS}")


@app.on_event("shutdown")
async def shutdown_event():
    logger.info("Shutting down AI Service")


if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8001)