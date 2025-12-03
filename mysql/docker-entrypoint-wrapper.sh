#!/bin/sh
set -e

# If secrets are mounted by docker-compose, they will be available at /run/secrets/<name>
# Read them and export as environment variables expected by MySQL's entrypoint.

SECRETS_DIR="/run/secrets"

# Helper to read a secret: prefer name without extension, fall back to .txt
read_secret() {
  name="$1"
  if [ -f "$SECRETS_DIR/$name" ]; then
    cat "$SECRETS_DIR/$name"
  elif [ -f "$SECRETS_DIR/${name}.txt" ]; then
    cat "$SECRETS_DIR/${name}.txt"
  else
    return 1
  fi
}

root_pw=$(read_secret "mysql_root_password" 2>/dev/null || true)
app_pw=$(read_secret "mysql_app_password" 2>/dev/null || true)

if [ -n "$root_pw" ]; then
  export MYSQL_ROOT_PASSWORD="$root_pw"
fi

if [ -n "$app_pw" ]; then
  export MYSQL_PASSWORD="$app_pw"
fi

# If you want to read MYSQL_USER or MYSQL_DATABASE from secrets, add similar blocks.

# Exec the original mysql entrypoint (present in the base image)
exec docker-entrypoint.sh "$@"
