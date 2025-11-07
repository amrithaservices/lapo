import os
import django

os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'election_cart.settings')
django.setup()

from django.contrib.auth import get_user_model

User = get_user_model()

# List all users
print("All users in database:")
print("-" * 60)
for user in User.objects.all():
    print(f"ID: {user.id}")
    print(f"  Username: {user.username}")
    print(f"  Email: {user.email}")
    print(f"  Role: {user.role}")
    print(f"  Is staff: {user.is_staff}")
    print(f"  Is superuser: {user.is_superuser}")
    print(f"  Is active: {user.is_active}")
    print()

# Count by role
print("\nUsers by role:")
print("-" * 60)
for role in ['admin', 'staff', 'user']:
    count = User.objects.filter(role=role).count()
    print(f"{role}: {count}")

# Show staff members specifically
print("\nStaff members (role='staff'):")
print("-" * 60)
staff_members = User.objects.filter(role='staff')
if staff_members.exists():
    for staff in staff_members:
        print(f"- {staff.username} ({staff.email})")
else:
    print("No staff members found")
