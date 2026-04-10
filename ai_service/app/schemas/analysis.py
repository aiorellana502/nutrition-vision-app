from pydantic import BaseModel, Field
from typing import List, Optional, Dict, Any
from .common import BoundingBox


class DetectedItem(BaseModel):
    food_name: str = Field(..., description="Name of detected food")
    food_name_normalized: str = Field(..., description="Normalized food name")
    
    portion_grams: float = Field(..., description="Estimated portion in grams")
    portion_description: Optional[str] = Field(None, description="Human-readable portion description")
    
    calories: float = Field(..., description="Calories for this portion")
    protein: float = Field(..., description="Protein in grams")
    carbohydrates: float = Field(..., description="Carbohydrates in grams")
    fat: float = Field(..., description="Fat in grams")
    fiber: float = Field(..., description="Fiber in grams")
    
    calories_per_100g: float = Field(..., description="Calories per 100g")
    protein_per_100g: float = Field(..., description="Protein per 100g")
    carbohydrates_per_100g: float = Field(..., description="Carbohydrates per 100g")
    fat_per_100g: float = Field(..., description="Fat per 100g")
    fiber_per_100g: float = Field(..., description="Fiber per 100g")
    
    confidence_score: float = Field(..., ge=0.0, le=1.0, description="Detection confidence (0-1)")
    
    bounding_box: Optional[BoundingBox] = Field(None, description="Bounding box coordinates")
    
    metadata: Dict[str, Any] = Field(default_factory=dict, description="Additional metadata")


class PipelineStageMetadata(BaseModel):
    stage_name: str
    duration_seconds: float
    success: bool
    details: Dict[str, Any] = Field(default_factory=dict)


class AnalysisResponse(BaseModel):
    detected_items: List[DetectedItem] = Field(..., description="List of detected food items")
    
    overall_confidence: float = Field(..., ge=0.0, le=1.0, description="Overall analysis confidence")
    image_quality_score: float = Field(..., ge=0.0, le=1.0, description="Image quality score")
    
    total_items: int = Field(..., description="Total number of items detected")
    total_calories: float = Field(..., description="Total calories from all items")
    
    pipeline_metadata: Dict[str, Any] = Field(default_factory=dict, description="Pipeline execution metadata")
    
    model_version: str = Field(..., description="Model version used for analysis")
    processing_time_seconds: float = Field(..., description="Total processing time")


class AnalysisRequest(BaseModel):
    """Request model for direct API calls (if needed for testing)"""
    image_base64: Optional[str] = Field(None, description="Base64 encoded image")
    image_url: Optional[str] = Field(None, description="URL to image")