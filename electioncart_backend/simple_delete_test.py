import requests

# First login
response = requests.post('http://localhost:8000/api/auth/login/', json={
    'username': 'aseeb',
    'password': 'Dr.aseeb123'
})
token = response.json()['token']
print(f"Token: {token[:30]}...")

# Try DELETE with token
headers = {'Authorization': f'Bearer {token}'}
print("\nTrying DELETE...")
r = requests.delete('http://localhost:8000/api/admin/products/images/3/', headers=headers)
print(f"Status: {r.status_code}")
print(f"Response: {r.text}")
print(f"Headers: {r.headers}")
