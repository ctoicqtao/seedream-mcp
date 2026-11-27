#!/usr/bin/env bash
# seedream-mcp 启动包装（stdio）
#   key：优先用环境变量 ARK_API_KEY；否则读 ARK_KEY_FILE（默认 /opt/webcli/tom/.ark-key）
#   模型：SEEDREAM_MODEL，默认 doubao-seedream-5-0-flash-260915
#   （2026-11-27 实测该账号只有 5.0-flash 可用；5.0-lite NotFound、4.5 ClosedEndpoint）
cd "$(dirname "$0")"
if [ -z "${ARK_API_KEY:-}" ]; then
  ARK_API_KEY="$(tr -d '[:space:]' < "${ARK_KEY_FILE:-/opt/webcli/tom/.ark-key}")"
fi
SEEDREAM_MODEL="${SEEDREAM_MODEL:-doubao-seedream-5-0-flash-260915}"
export ARK_API_KEY SEEDREAM_MODEL MCP_TRANSPORT=stdio
exec node build/index.js
