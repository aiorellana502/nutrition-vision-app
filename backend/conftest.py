import pytest
from django.contrib.auth import get_user_model
from rest_framework.test import APIClient

User = get_user_model()


@pytest.fixture
def api_client():
    return APIClient()


@pytest.fixture
def user(db):
    return User.objects.create_user(
        email='testuser@example.com',
        password='testpass123',
        first_name='Test',
        last_name='User'
    )


@pytest.fixture
def authenticated_client(user, api_client):
    api_client.force_authenticate(user=user)
    return api_client


@pytest.fixture
def user_with_profile(user):
    from apps.users.models import UserProfile
    UserProfile.objects.create(
        user=user,
        height=175.0,
        weight=70.0,
        date_of_birth='1990-01-01',
        gender='M'
    )
    return user