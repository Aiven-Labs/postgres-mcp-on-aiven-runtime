#!/bin/bash
set -eu

: "${DATABASE_URI:?DATABASE_URI is not set}"
: "${MCP_AUTH_TOKEN:?MCP_AUTH_TOKEN is not set}"

# MCP server listens on localhost only; Caddy is the public face on :8000
postgres-mcp \
  --access-mode=restricted \
  --transport=streamable-http \
  --streamable-http-host=127.0.0.1 \
  --streamable-http-port=8001 &

caddy run --config /etc/caddy/Caddyfile --adapter caddyfile &

# Exit (so Runtime restarts the app) if either process dies
wait -n
exit 1
