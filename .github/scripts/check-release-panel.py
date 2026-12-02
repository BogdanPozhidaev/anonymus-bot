import base64
import hmac
import json
import os
import sys
import time
import urllib.request

origin = "http://127.0.0.1:" + os.environ.get("PANEL_HTTP_PORT", "8080")
password = sys.stdin.readline().rstrip("\n")


def request(path, data=None, token=None):
    headers = {"Content-Type": "application/json"}
    if token:
        headers["Authorization"] = f"Bearer {token}"
    body = None if data is None else json.dumps(data).encode()
    with urllib.request.urlopen(urllib.request.Request(origin + path, body, headers), timeout=10) as response:
        return response.read()


def api(path, data=None, token=None):
    return json.loads(request("/api" + path, data, token))


def login():
    return api("/auth/login", {"login": "fixture-admin", "password": password})


def verify(pending, secret):
    key = base64.b32decode(secret + "=" * (-len(secret) % 8))
    counter = int(time.time()) // 30
    digest = hmac.digest(key, counter.to_bytes(8, "big"), "sha1")
    offset = digest[-1] & 15
    code = (int.from_bytes(digest[offset:offset + 4], "big") & 0x7FFFFFFF) % 1_000_000
    session = api("/auth/totp/verify", {"pending_token": pending, "code": f"{code:06d}"})
    assert session["role"] == "admin"
    return session["session_token"]


assert api("/health")["status"] == "ok"
enrollment = login()
assert enrollment["status"] == "totp_setup_required"
secret = enrollment["totp_secret"]
token = verify(enrollment["pending_token"], secret)
api("/auth/logout", {}, token)
challenge = login()
assert challenge["status"] == "totp_required"
token = verify(challenge["pending_token"], secret)
session = api("/sessions", {"title": "Проверка развёртывания"}, token)
assert any(item["id"] == session["id"] for item in api("/sessions", token=token)["sessions"])
assert api(f"/sessions/{session['id']}", token=token)["title"] == "Проверка развёртывания"
assert b"/assets/" in request(f"/sessions/{session['id']}")
print("Health, administrator enrollment, repeat TOTP sign-in and session creation passed.")
