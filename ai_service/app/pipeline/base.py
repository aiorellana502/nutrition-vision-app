from abc import ABC, abstractmethod
from typing import Any, List, Dict
from PIL import Image


class PipelineStage(ABC):
    """
    Base class for all pipeline stages.
    Each stage should be independently replaceable.
    """
    
    @abstractmethod
    def process(self, *args, **kwargs) -> Any:
        """
        Main processing method for the stage.
        Should be overridden by subclasses.
        """
        pass
    
    def validate_input(self, *args, **kwargs) -> bool:
        """
        Validate inputs before processing.
        Can be overridden by subclasses.
        """
        return True