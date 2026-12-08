FROM python:3.12-slim

RUN apt-get update \
 && apt-get install -y --no-install-recommends git ca-certificates \
 && rm -rf /var/lib/apt/lists/*

# Postgres MCP Pro, pinned to a known commit (the PyPI release is stale)
RUN pip install --no-cache-dir \
    "postgres-mcp @ git+https://github.com/crystaldba/postgres-mcp@03c9b31684c178dff0a4139811626411083cebf6"

# Caddy: bearer-token check in front of the unauthenticated MCP server
COPY --from=caddy:2 /usr/bin/caddy /usr/local/bin/caddy
COPY Caddyfile /etc/caddy/Caddyfile
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 8000
CMD ["/entrypoint.sh"]
