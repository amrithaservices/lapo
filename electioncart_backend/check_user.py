import os
import django

os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'election_cart.settings')
django.setup()

from django.contrib.auth import authenticate, get_user_model

User = get_user_model()

# Check if user exists
try:
    user = User.objects.get(username='aseeb')
    print(f'✓ User found: {user.username}')
    print(f'  Email: {user.email}')
    print(f'  Role: {user.role}')
    print(f'  Is active: {user.is_active}')
    print(f'  Is staff: {user.is_staff}')
    print(f'  Is superuser: {user.is_superuser}')
    
    # Test authentication
    print('\nTesting authentication with password: Dr.aseeb123')
    auth_user = authenticate(username='aseeb', password='Dr.aseeb123')
    if auth_user:
        print('✓ Authentication successful!')
    else:
        print('✗ Authentication failed!')
        print('\nResetting password to: Dr.aseeb123')
        user.set_password('Dr.aseeb123')
        user.save()
        print('✓ Password reset complete')
        
        # Test again
        auth_user = authenticate(username='aseeb', password='Dr.aseeb123')
        if auth_user:
            print('✓ Authentication now works!')
        else:
            print('✗ Still failing - there may be another issue')
            
except User.DoesNotExist:
    print('✗ User "aseeb" not found')
    print('\nCreating user...')
    user = User.objects.create_superuser(
        username='aseeb',
        email='aseeb@electioncart.com',
        password='Dr.aseeb123'
    )
    user.role = 'admin'
    user.save()
    print('✓ User created successfully')
