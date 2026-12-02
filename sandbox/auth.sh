#!/bin/sh
set -eu
persona=${COFACTOR_AUTH_PERSONA:?missing persona}
password=$(printf '%s' "$COFACTOR_PERSONAS" | jq -er --arg p "$persona" '.[$p].password')
token=$(jq -n --arg p "$password" '{username:"admin",password:$p}' |
  curl -fsS -H 'content-type: application/json' --data-binary @- "$WEB_URL/api/auth/login" | jq -er .token)
# Umami keeps its session token in localStorage as a JSON string.
jq -n --arg o "$WEB_URL" --arg t "$token" \
  '{cookies: [], origins: [{origin: $o, localStorage: [{name: "umami.auth", value: ($t | tojson)}]}]}'
