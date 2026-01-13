#!/usr/bin/env python
"""Test quiz creation end-to-end"""
import os
import sys

# Setup Django environment
sys.path.insert(0, '/app/src')
sys.path.insert(0, '/app/src/application')
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'aws_exam_web.settings')

import django
django.setup()

from django.test import Client

# Create test client
client = Client(SERVER_NAME='localhost')

# GET the form page
print("1. Getting quiz start page...")
response = client.get('/quiz/start/')
print(f"   Status: {response.status_code}")

# POST to create quiz
print("\n2. Creating quiz session...")
response = client.post('/quiz/start/', {
    'domain': 'Development',
    'count': 5
})
print(f"   Status: {response.status_code}")

if response.status_code == 302:  # Redirect
    print(f"   Redirected to: {response.url}")
    
    # Check session
    session_data = response.wsgi_request.session.get('quiz_session')
    if session_data:
        print(f"\n✓ Quiz session created successfully!")
        print(f"  Session ID: {session_data['session_id']}")
        print(f"  Questions: {len(session_data['questions'])}")
        print(f"  First question: {session_data['questions'][0]['text'][:60]}...")
    else:
        print("\n✗ No quiz session found in response")
else:
    print(f"\n✗ Unexpected response code: {response.status_code}")
    print(f"   Content: {response.content[:500]}")
