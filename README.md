# Defiance Agent Skills & MCP Setup

Official Agent Skills (`SKILL.md`) and client configs for connecting **Claude Code**, **Claude Desktop**, **Cursor**, **Codex**, **Antigravity**, **VS Code**, and **ChatGPT** to [Defiance AI Studio](https://defiance.so) and Defiance Core over the hosted Model Context Protocol (MCP) endpoint.

No local MCP server build or `npm install` required.

## Hosted MCP Endpoint

```text
https://mcp.defiance.so/mcp
```

- **Without an API key:** 23 public read-only tools for live markets, alternative data feeds (Google Trends, Mindshare, X Social, funding, Polymarket, Kalshi, memecoin callouts), Marketplace strategies, Flagship Vault stats, and Core venue data.
- **With an API key (`Authorization: Bearer 0x...`):** Lists 40 tools, including historical backtesting, holdout optimization, FlowGraph validation, saved strategies, Dee research chat, account/position reads, and live actions (trading and changing strategies require a Trade API key; Read keys stay read-only).

Create an API key anytime at [defiance.so](https://defiance.so) in **Account menu → Settings → API keys**. API keys can never withdraw or move funds out.

## Quick Connect

### Claude Code

```bash
claude mcp add --transport http defiance https://mcp.defiance.so/mcp \
  --header "Authorization: Bearer 0xYOUR_API_KEY"
```

*(Omit `--header` for public read-only access.)*

### Cursor (`.cursor/mcp.json` or `~/.cursor/mcp.json`)

```json
{
  "mcpServers": {
    "defiance": {
      "url": "https://mcp.defiance.so/mcp",
      "headers": {
        "Authorization": "Bearer 0xYOUR_API_KEY"
      }
    }
  }
}
```

### Antigravity

```bash
agy mcp add --type http \
  -H "Authorization: Bearer 0xYOUR_API_KEY" \
  defiance https://mcp.defiance.so/mcp
```

Or add to `~/.gemini/config/mcp_config.json`:

```json
{
  "mcpServers": {
    "defiance": {
      "serverUrl": "https://mcp.defiance.so/mcp",
      "headers": {
        "Authorization": "Bearer 0xYOUR_API_KEY"
      },
      "timeoutSeconds": 600
    }
  }
}
```

### Codex CLI (`~/.codex/config.toml`)

```toml
[mcp_servers.defiance]
url = "https://mcp.defiance.so/mcp"
bearer_token_env_var = "DEFIANCE_API_KEY"
```

### VS Code (`.vscode/mcp.json`)

```json
{
  "servers": {
    "defiance": {
      "type": "http",
      "url": "https://mcp.defiance.so/mcp",
      "headers": {
        "Authorization": "Bearer ${input:defiance_api_key}"
      }
    }
  }
}
```

### Claude Desktop & ChatGPT

Add a Custom Connector / Remote MCP server with URL `https://mcp.defiance.so/mcp` and your Bearer API key header. See [`configs/`](./configs) for ready-to-copy templates.

## Install Agent Skills

Skills teach your coding or research agent *how* to use Defiance tools accurately (4-block FlowGraph rules, out-of-sample backtest checks, 6-decimal USDC handling, and read-only safety).

```bash
npx skills add defiance-eng/defiance-skills
```

Or copy any folder from [`skills/`](./skills) into your agent's skills directory (`.claude/skills/`, `.cursor/skills/`, `.agents/skills/`, or `~/.gemini/config/skills/`).

### Included Skills

| Skill | What it teaches your agent |
| --- | --- |
| [`defiance-research`](./skills/defiance-research/SKILL.md) | Query live markets, alt feeds, Polymarket/Kalshi spreads, CT accounts, Marketplace templates, and Flagship Vault metrics. |
| [`defiance-strategy-builder`](./skills/defiance-strategy-builder/SKILL.md) | Compose valid 4-block FlowGraphs (`Data → Model → Strategy → Order`), run leak-free backtests, check `executedRule`, and verify with holdout optimization. |
| [`defiance-account-monitor`](./skills/defiance-account-monitor/SKILL.md) | Inspect Core balances, open positions, Studio live runs, and Dee proposals with proper 6-decimal USDC formatting and safety guardrails. |

## Documentation

- Full docs: [docs.defiance.so](https://docs.defiance.so)
- MCP guide: [docs.defiance.so/mcp/overview](https://docs.defiance.so/mcp/overview)
- LLM-friendly index: [docs.defiance.so/llms.txt](https://docs.defiance.so/llms.txt)

## License

MIT
