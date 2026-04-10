from rest_framework import serializers
from .models import InferenceJob, InferenceResultRaw, ModelVersion
from .enums import JobStatusEnum


class ModelVersionSerializer(serializers.ModelSerializer):
    class Meta:
        model = ModelVersion
        fields = ['id', 'name', 'version', 'model_type', 'description', 'is_active']


class InferenceJobSerializer(serializers.ModelSerializer):
    model_version = ModelVersionSerializer(read_only=True)
    status_display = serializers.CharField(source='get_status_display', read_only=True)

    class Meta:
        model = InferenceJob
        fields = [
            'id', 'status', 'status_display', 'image_path', 'image_url',
            'model_version', 'started_at', 'completed_at', 'failed_at',
            'error_message', 'processing_time_seconds', 'created_at', 'updated_at'
        ]
        read_only_fields = [
            'id', 'status', 'started_at', 'completed_at', 'failed_at',
            'error_message', 'processing_time_seconds', 'created_at', 'updated_at'
        ]


class DetectedItemSerializer(serializers.Serializer):
    food_name = serializers.CharField()
    food_name_normalized = serializers.CharField(required=False)
    portion_grams = serializers.FloatField()
    portion_description = serializers.CharField(required=False, allow_blank=True)
    calories = serializers.FloatField()
    protein = serializers.FloatField()
    carbohydrates = serializers.FloatField()
    fat = serializers.FloatField()
    fiber = serializers.FloatField()
    confidence_score = serializers.FloatField()
    bounding_box = serializers.DictField(required=False)
    metadata = serializers.DictField(required=False)


class InferenceResultRawSerializer(serializers.ModelSerializer):
    detected_items = DetectedItemSerializer(many=True)
    total_calories = serializers.SerializerMethodField()
    item_count = serializers.SerializerMethodField()

    class Meta:
        model = InferenceResultRaw
        fields = [
            'id', 'job', 'detected_items', 'overall_confidence',
            'image_quality_score', 'total_calories', 'item_count',
            'pipeline_metadata', 'created_at'
        ]
        read_only_fields = ['id', 'created_at']

    def get_total_calories(self, obj):
        return obj.get_total_calories()

    def get_item_count(self, obj):
        return obj.get_item_count()


class AnalysisRequestSerializer(serializers.Serializer):
    image = serializers.ImageField(required=True)
    category = serializers.CharField(required=True)
    meal_date = serializers.DateField(required=True)
    meal_time = serializers.TimeField(required=True)
    name = serializers.CharField(required=False, allow_blank=True)
    notes = serializers.CharField(required=False, allow_blank=True)


class AnalysisResponseSerializer(serializers.Serializer):
    job_id = serializers.UUIDField()
    status = serializers.CharField()
    message = serializers.CharField()


class AnalysisStatusSerializer(serializers.Serializer):
    job_id = serializers.UUIDField()
    status = serializers.CharField()
    progress = serializers.IntegerField(required=False)
    result = InferenceResultRawSerializer(required=False)
    error_message = serializers.CharField(required=False)


class ManualCorrectionSerializer(serializers.Serializer):
    items = serializers.ListField(child=serializers.DictField())
    notes = serializers.CharField(required=False, allow_blank=True)