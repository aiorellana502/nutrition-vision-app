from fastapi import APIRouter, UploadFile, File, HTTPException
from app.schemas.analysis import AnalysisResponse
from app.services.analysis_service import AnalysisService
from app.utils.validators import validate_image_file
from PIL import Image
import logging
import io

logger = logging.getLogger(__name__)

router = APIRouter()

analysis_service = AnalysisService()


@router.post("/analyze", response_model=AnalysisResponse)
async def analyze_image(file: UploadFile = File(...)):
    """
    Analyze food image and return detected items with nutrition information
    
    This endpoint:
    1. Validates the uploaded image
    2. Runs it through the analysis pipeline
    3. Returns detected food items with nutrition data
    """
    
    logger.info(f"Received analysis request for file: {file.filename}")
    
    # Validate file
    validate_image_file(file)
    
    try:
        # Read image
        image_bytes = await file.read()
        image = Image.open(io.BytesIO(image_bytes))
        
        # Convert to RGB if needed
        if image.mode != 'RGB':
            image = image.convert('RGB')
        
        # Run analysis
        result = await analysis_service.analyze(image)
        
        logger.info(f"Analysis completed: {result.total_items} items detected")
        
        return result
        
    except Exception as e:
        logger.error(f"Error during analysis: {str(e)}", exc_info=True)
        raise HTTPException(status_code=500, detail=f"Analysis failed: {str(e)}")
    
    finally:
        await file.close()