from rest_framework.views import exception_handler
from rest_framework.response import Response
from rest_framework import status
import logging

logger = logging.getLogger(__name__)


class BaseAPIException(Exception):
    default_detail = 'A server error occurred.'
    default_code = 'error'
    status_code = status.HTTP_500_INTERNAL_SERVER_ERROR

    def __init__(self, detail=None, code=None):
        if detail is None:
            detail = self.default_detail
        if code is None:
            code = self.default_code

        self.detail = detail
        self.code = code


class ValidationError(BaseAPIException):
    status_code = status.HTTP_400_BAD_REQUEST
    default_detail = 'Invalid data provided.'
    default_code = 'validation_error'


class NotFoundError(BaseAPIException):
    status_code = status.HTTP_404_NOT_FOUND
    default_detail = 'Resource not found.'
    default_code = 'not_found'


class PermissionDeniedError(BaseAPIException):
    status_code = status.HTTP_403_FORBIDDEN
    default_detail = 'You do not have permission to perform this action.'
    default_code = 'permission_denied'


class AIServiceError(BaseAPIException):
    status_code = status.HTTP_503_SERVICE_UNAVAILABLE
    default_detail = 'AI service is currently unavailable.'
    default_code = 'ai_service_error'


def custom_exception_handler(exc, context):
    response = exception_handler(exc, context)

    if response is not None:
        custom_response_data = {
            'error': {
                'code': getattr(exc, 'code', 'error'),
                'detail': response.data
            }
        }
        response.data = custom_response_data

    if isinstance(exc, BaseAPIException):
        logger.error(f"API Exception: {exc.detail}", exc_info=True)
        return Response(
            {
                'error': {
                    'code': exc.code,
                    'detail': exc.detail
                }
            },
            status=exc.status_code
        )

    if response is None:
        logger.error(f"Unhandled exception: {str(exc)}", exc_info=True)
        return Response(
            {
                'error': {
                    'code': 'internal_server_error',
                    'detail': 'An unexpected error occurred.'
                }
            },
            status=status.HTTP_500_INTERNAL_SERVER_ERROR
        )

    return response