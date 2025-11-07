import os
import django

os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'election_cart.settings')
django.setup()

from django.conf import settings

print("Cloudinary Configuration:")
print("-" * 60)
print(f"CLOUD_NAME: {settings.CLOUDINARY_STORAGE.get('CLOUD_NAME', 'NOT SET')}")
print(f"API_KEY: {settings.CLOUDINARY_STORAGE.get('API_KEY', 'NOT SET')}")
print(f"API_SECRET: {'*' * 10 if settings.CLOUDINARY_STORAGE.get('API_SECRET') else 'NOT SET'}")
print(f"USE_CLOUDINARY: {settings.USE_CLOUDINARY}")
print(f"DEFAULT_FILE_STORAGE: {settings.DEFAULT_FILE_STORAGE}")

if settings.USE_CLOUDINARY:
    print("\n✓ Cloudinary is enabled")
    
    # Test Cloudinary connection
    try:
        import cloudinary
        import cloudinary.uploader
        import cloudinary.api
        
        print("\nTesting Cloudinary connection...")
        # Try to get account details
        result = cloudinary.api.ping()
        print(f"✓ Cloudinary connection successful: {result}")
    except Exception as e:
        print(f"✗ Cloudinary connection failed: {e}")
        import traceback
        traceback.print_exc()
else:
    print("\n✗ Cloudinary is NOT enabled - using local storage")
    print("  Make sure all Cloudinary credentials are set in .env file")
