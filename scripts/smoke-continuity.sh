#!/usr/bin/env bash
set -euo pipefail

: "${MEMQ_API_KEY:?Set MEMQ_API_KEY before running the smoke test.}"
MEMQ_MCP_URL="${MEMQ_MCP_URL:-https://mcp.multinex.ai/mcp/v1}"

curl -sS "$MEMQ_MCP_URL" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -H "Authorization: Bearer $MEMQ_API_KEY" \
  --data-binary @examples/save-memory/request.json

printf "\n\n--- teammate recall in a fresh request ---\n"

curl -sS "$MEMQ_MCP_URL" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -H "Authorization: Bearer $MEMQ_API_KEY" \
  --data-binary @examples/recall-memory/request.json
