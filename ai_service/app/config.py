from pydantic_settings import BaseSettings
from typing import List


class Settings(BaseSettings):
    # Environment
    ENVIRONMENT: str = "development"
    LOG_LEVEL: str = "INFO"
    
    # Model Configuration
    MODEL_VERSION: str = "v1.0.0-mock"
    MODEL_PATH: str = "/models/"
    
    # Pipeline Configuration
    ENABLE_QUALITY_CHECK: bool = True
    MIN_IMAGE_SIZE: int = 224
    MAX_IMAGE_SIZE: int = 4096
    SUPPORTED_FORMATS: List[str] = ["jpg", "jpeg", "png"]
    
    # Mock Configuration
    USE_MOCK_MODELS: bool = True
    MOCK_PROCESSING_DELAY: float = 2.0
    
    class Config:
        env_file = ".env"
        case_sensitive = True


settings = Settings()