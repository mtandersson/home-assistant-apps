#!/bin/sh
set -eu

CONFIG="/data/options.json"

TUNNEL_ID="$(jq -r '.tunnel_id' "$CONFIG")"
CONTROL_PLANE_API_KEY="$(jq -r '.openai_api_key' "$CONFIG")"
LOG_LEVEL="$(jq -r '.log_level // "info"' "$CONFIG")"

if [ -z "$TUNNEL_ID" ] || [ "$TUNNEL_ID" = "null" ]; then
    echo "ERROR: tunnel_id is missing"
    exit 1
fi

if [ -z "$CONTROL_PLANE_API_KEY" ] || [ "$CONTROL_PLANE_API_KEY" = "null" ]; then
    echo "ERROR: openai_api_key is missing"
    exit 1
fi

if [ -z "${SUPERVISOR_TOKEN:-}" ]; then
    echo "ERROR: SUPERVISOR_TOKEN is missing"
    exit 1
fi

export CONTROL_PLANE_TUNNEL_ID="$TUNNEL_ID"
export CONTROL_PLANE_API_KEY

# Home Assistant Core MCP endpoint through Supervisor's internal API proxy.
export MCP_SERVER_URL="http://supervisor/core/api/mcp/assist"

# Keep the HA credential local to the final HA hop.
export HA_AUTH_HEADER="Bearer ${SUPERVISOR_TOKEN}"
export MCP_EXTRA_HEADERS="Authorization: env:HA_AUTH_HEADER"
# Supervisor authenticates the MCP request using the header above.
export MCP_OAUTH_DISCOVERY=disabled

export LOG_LEVEL
export LOG_FORMAT="json"

echo "Starting OpenAI MCP Tunnel"
echo "MCP target: ${MCP_SERVER_URL}"

exec su-exec 65532:65532 /usr/bin/tunnel-client run