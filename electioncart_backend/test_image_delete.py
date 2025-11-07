import requests
import json

# Login first
login_url = 'http://localhost:8000/api/auth/login/'
login_data = {
    'username': 'aseeb',
    'password': 'Dr.aseeb123'
}

print("Logging in...")
response = requests.post(login_url, json=login_data)
print(f"Login status: {response.status_code}")

if response.status_code == 200:
    token = response.json()['token']
    print(f"Token received: {token[:20]}...")
    
    # Try to delete image with ID 3
    delete_url = 'http://localhost:8000/api/admin/products/images/3/'
    headers = {
        'Authorization': f'Bearer {token}'
    }
    
    print(f"\nAttempting DELETE {delete_url}")
    delete_response = requests.delete(delete_url, headers=headers)
    print(f"DELETE status: {delete_response.status_code}")
    print(f"Response: {delete_response.text}")
    
    # Check what methods are allowed
    options_response = requests.options(delete_url, headers=headers)
    print(f"\nOPTIONS status: {options_response.status_code}")
    print(f"Allowed methods: {options_response.headers.get('Allow', 'Not specified')}")
else:
    print(f"Login failed: {response.text}")
