"""
Task 2: Fetch and display a post Using GET Request
"""

import httpx

url = "https://httpbin.io/json"

response = httpx.get(url)   # httpx object, get() method, returns a response object

print("status:", response.status_code)

# only print the JSON if the request actually worked
if response.status_code == 200:
    print(response.json())
else:
    print("GET failed")

# a bad url, just to see the other status code
bad_url = "https://httpbin.io/jsoon"
bad_response = httpx.get(bad_url)
print("bad status:", bad_response.status_code)
if bad_response.status_code == 200:
    print(bad_response.json())
else:
    print("that request failed, so I'm not printing the body")
