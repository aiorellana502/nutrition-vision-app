from pydantic import BaseModel, Field
from typing import Optional, Dict, Any


class HealthResponse(BaseModel):
    status: str
    version: str
    environment: str
    model_version: str


class ErrorResponse(BaseModel):
    error: str
    detail: Optional[str] = None
    code: Optional[str] = None


class BoundingBox(BaseModel):
    x_min: float = Field(..., description="Minimum x coordinate (normalized 0-1)")
    y_min: float = Field(..., description="Minimum y coordinate (normalized 0-1)")
    x_max: float = Field(..., description="Maximum x coordinate (normalized 0-1)")
    y_max: float = Field(..., description="Maximum y coordinate (normalized 0-1)")
    confidence: Optional[float] = Field(None, description="Detection confidence")