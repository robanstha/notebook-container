#!/bin/sh
set -eu

port="${JUPYTER_PORT:-9999}"
root_dir="${JUPYTER_ROOT_DIR:-/projects}"
cmd="${JUPYTER_CMD:-lab}"
token="${JUPYTER_TOKEN:-}"
disable_auth="${JUPYTER_DISABLE_AUTH:-false}"

set -- jupyter "$cmd" \
  --ServerApp.ip=0.0.0.0 \
  --ServerApp.port="$port" \
  --ServerApp.open_browser=False \
  --ServerApp.root_dir="$root_dir"

case "$disable_auth" in
  1|true|TRUE|yes|YES)
    set -- "$@" --IdentityProvider.token=
    ;;
  *)
    if [ -n "$token" ]; then
      set -- "$@" --IdentityProvider.token="$token"
    fi
    ;;
esac

exec "$@"
