import pytest
from django.urls import reverse
from rest_framework import status
from django.contrib.auth import get_user_model

User = get_user_model()


@pytest.mark.django_db
class TestAuthViews:
    def test_register(self, api_client):
        url = reverse('users:register')
        data = {
            'email': 'newuser@example.com',
            'password': 'SecurePass123!',
            'password_confirm': 'SecurePass123!',
            'first_name': 'New',
            'last_name': 'User'
        }
        response = api_client.post(url, data, format='json')
        assert response.status_code == status.HTTP_201_CREATED
        assert 'user' in response.data
        assert 'tokens' in response.data
        assert User.objects.filter(email='newuser@example.com').exists()

    def test_login_success(self, api_client, user):
        url = reverse('users:login')
        data = {
            'email': 'testuser@example.com',
            'password': 'testpass123'
        }
        response = api_client.post(url, data, format='json')
        assert response.status_code == status.HTTP_200_OK
        assert 'user' in response.data
        assert 'tokens' in response.data

    def test_login_invalid_credentials(self, api_client, user):
        url = reverse('users:login')
        data = {
            'email': 'testuser@example.com',
            'password': 'wrongpassword'
        }
        response = api_client.post(url, data, format='json')
        assert response.status_code == status.HTTP_401_UNAUTHORIZED

    def test_me_authenticated(self, authenticated_client, user):
        url = reverse('users:me')
        response = authenticated_client.get(url)
        assert response.status_code == status.HTTP_200_OK
        assert response.data['email'] == user.email

    def test_me_unauthenticated(self, api_client):
        url = reverse('users:me')
        response = api_client.get(url)
        assert response.status_code == status.HTTP_401_UNAUTHORIZED


@pytest.mark.django_db
class TestProfileViews:
    def test_get_profile(self, authenticated_client, user_with_profile):
        url = reverse('users:profile')
        response = authenticated_client.get(url)
        assert response.status_code == status.HTTP_200_OK
        assert 'gender' in response.data
        assert 'height' in response.data

    def test_update_profile(self, authenticated_client, user_with_profile):
        url = reverse('users:profile')
        data = {
            'height': 180.0,
            'weight': 75.0,
            'activity_level': 'very'
        }
        response = authenticated_client.patch(url, data, format='json')
        assert response.status_code == status.HTTP_200_OK
        assert response.data['height'] == 180.0
        assert response.data['weight'] == 75.0