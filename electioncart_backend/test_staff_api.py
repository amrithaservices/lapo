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
    
    # Get staff list
    staff_url = 'http://localhost:8000/api/admin/staff/'
    headers = {
        'Authorization': f'Bearer {token}'
    }
    
    print("\nFetching staff list...")
    staff_response = requests.get(staff_url, headers=headers)
    print(f"Staff API status: {staff_response.status_code}")
    print(f"Response: {json.dumps(staff_response.json(), indent=2)}")
else:
    print(f"Login failed: {response.text}")
