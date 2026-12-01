EXISTING=$(kubectl get secret "$SECRET_NAME" -n "$NS" \
  -o jsonpath="{.data.$KEY}" 2>/dev/null || true)
if [ -n "$EXISTING" ]; then
  echo "Key $KEY already exists, skipping"
  exit 0
fi

SECRET=$(tr -dc 'a-zA-Z0-9' < /dev/urandom | head -c 48 || true)
kubectl patch secret "$SECRET_NAME" -n "$NS" \
  --type=merge \
  -p="{\"data\":{\"$KEY\":\"$(printf '%s' "$SECRET" | base64 | tr -d '\n')\"}}"
