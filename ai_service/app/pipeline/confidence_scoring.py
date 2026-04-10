from typing import List, Dict
import logging

logger = logging.getLogger(__name__)


class ConfidenceScorer:
    """
    Stage 6: Confidence Scoring
    
    Combines confidence scores from different pipeline stages
    to produce overall confidence for each detected item
    """
    
    def score(self, classifications: List[Dict], portions: List[Dict],
              nutrition_data: List[Dict], segments: List[Dict]) -> List[Dict]:
        """
        Calculate confidence scores for all detected items
        """
        logger.info(f"Calculating confidence scores for {len(nutrition_data)} items")
        
        scored_items = []
        
        for nutrition in nutrition_data:
            # Find corresponding data from other stages
            classification = next(
                (c for c in classifications if c['segment_id'] == nutrition['segment_id']),
                None
            )
            portion = next(
                (p for p in portions if p['segment_id'] == nutrition['segment_id']),
                None
            )
            segment = next(
                (s for s in segments if s['segment_id'] == nutrition['segment_id']),
                None
            )
            
            if classification and portion and segment:
                scored_item = self._calculate_confidence(
                    nutrition,
                    classification,
                    portion,
                    segment
                )
                scored_items.append(scored_item)
        
        return scored_items
    
    def _calculate_confidence(self, nutrition: Dict, classification: Dict,
                             portion: Dict, segment: Dict) -> Dict:
        """
        Calculate overall confidence by combining scores from all stages
        """
        # Get individual confidences
        detection_conf = segment['bounding_box'].get('confidence', 0.9)
        classification_conf = classification.get('classification_confidence', 0.85)
        portion_conf = portion.get('estimation_confidence', 0.75)
        nutrition_conf = nutrition.get('nutrition_confidence', 0.90)
        
        # Weighted average (can be tuned)
        weights = {
            'detection': 0.25,
            'classification': 0.35,
            'portion': 0.25,
            'nutrition': 0.15
        }
        
        overall_confidence = (
            detection_conf * weights['detection'] +
            classification_conf * weights['classification'] +
            portion_conf * weights['portion'] +
            nutrition_conf * weights['nutrition']
        )
        
        # Create scored item with all data
        scored_item = {
            **nutrition,
            'confidence_score': round(overall_confidence, 2),
            'confidence_breakdown': {
                'detection': round(detection_conf, 2),
                'classification': round(classification_conf, 2),
                'portion_estimation': round(portion_conf, 2),
                'nutrition_mapping': round(nutrition_conf, 2)
            },
            'bounding_box': segment['bounding_box'],
            'metadata': {
                'segment_id': nutrition['segment_id'],
                'estimation_method': portion.get('estimation_method', 'unknown'),
                'nutrition_source': nutrition.get('nutrition_source', 'unknown')
            }
        }
        
        return scored_item