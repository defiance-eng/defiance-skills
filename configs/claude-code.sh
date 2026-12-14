#!/usr/bin/env bash
# Connect Claude Code to Defiance hosted MCP (replace 0xYOUR_API_KEY from defiance.so -> Settings -> API keys)
claude mcp add --transport http defiance https://defiance.so/api/mcp/ \
  --header "Authorization: Bearer ${DEFIANCE_API_KEY:-0xYOUR_API_KEY}"
