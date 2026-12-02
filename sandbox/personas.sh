#!/bin/sh
# Umami ships one admin user (username admin, password umami). Give it the
# persona's generated password, changing it only when it is not set yet.
set -eu
base=http://127.0.0.1:3000
new=$(printf '%s' "$COFACTOR_PERSONAS" | jq -r .admin.password)
login() {
  jq -n --arg p "$1" '{username:"admin",password:$p}' |
    curl -fsS -H 'content-type: application/json' --data-binary @- "$base/api/auth/login" 2>/dev/null | jq -r '.token // empty'
}
i=0
until curl -fsS "$base/api/heartbeat" >/dev/null 2>&1; do
  i=$((i + 1)); [ "$i" -lt 60 ] || { echo "umami did not come up" >&2; exit 1; }
  sleep 2
done
[ -z "$(login "$new")" ] || exit 0
token=$(login umami)
[ -n "$token" ] || { echo "admin can sign in with neither password" >&2; exit 1; }
jq -n --arg c umami --arg n "$new" '{currentPassword:$c,newPassword:$n}' |
  curl -fsS -H "authorization: Bearer $token" -H 'content-type: application/json' --data-binary @- "$base/api/me/password" >/dev/null
