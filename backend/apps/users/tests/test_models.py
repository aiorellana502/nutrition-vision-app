import pytest
from django.contrib.auth import get_user_model
from apps.users.models import UserProfile
from datetime import date

User = get_user_model()


@pytest.mark.django_db
class TestUserModel:
    def test_create_user(self):
        user = User.objects.create_user(
            email='test@example.com',
            password='testpass123',
            first_name='Test',
            last_name='User'
        )
        assert user.email == 'test@example.com'
        assert user.check_password('testpass123')
        assert user.is_active is True
        assert user.is_staff is False
        assert user.is_superuser is False

    def test_create_superuser(self):
        user = User.objects.create_superuser(
            email='admin@example.com',
            password='adminpass123'
        )
        assert user.is_staff is True
        assert user.is_superuser is True
        assert user.is_active is True

    def test_user_string_representation(self):
        user = User.objects.create_user(
            email='test@example.com',
            password='testpass123'
        )
        assert str(user) == 'test@example.com'

    def test_get_full_name(self):
        user = User.objects.create_user(
            email='test@example.com',
            password='testpass123',
            first_name='John',
            last_name='Doe'
        )
        assert user.get_full_name() == 'John Doe'


@pytest.mark.django_db
class TestUserProfileModel:
    def test_create_profile(self, user):
        profile = UserProfile.objects.create(
            user=user,
            date_of_birth=date(1990, 1, 1),
            gender='M',
            height=175.0,
            weight=70.0
        )
        assert profile.user == user
        assert profile.gender == 'M'

    def test_calculate_bmr_male(self, user):
        profile = UserProfile.objects.create(
            user=user,
            date_of_birth=date(1990, 1, 1),
            gender='M',
            height=175.0,
            weight=70.0
        )
        bmr = profile.calculate_bmr()
        assert bmr is not None
        assert bmr > 0

    def test_calculate_bmr_female(self, user):
        profile = UserProfile.objects.create(
            user=user,
            date_of_birth=date(1990, 1, 1),
            gender='F',
            height=165.0,
            weight=60.0
        )
        bmr = profile.calculate_bmr()
        assert bmr is not None
        assert bmr > 0

    def test_calculate_tdee(self, user):
        profile = UserProfile.objects.create(
            user=user,
            date_of_birth=date(1990, 1, 1),
            gender='M',
            height=175.0,
            weight=70.0,
            activity_level='moderate'
        )
        tdee = profile.calculate_tdee()
        assert tdee is not None
        assert tdee > profile.calculate_bmr()