import os

environment = os.environ.get('DJANGO_SETTINGS_MODULE', 'config.settings.development')

if 'production' in environment:
    from .production import *
elif 'test' in environment:
    from .test import *
else:
    from .development import *