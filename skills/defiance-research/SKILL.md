---
name: defiance-research
description: Research crypto perps, equities, prediction markets (Polymarket & Kalshi), alternative data feeds, Crypto Twitter accounts, Marketplace strategies, and Defiance Vaults using the Defiance MCP server.
---

# Defiance Market & Alt-Data Research

Use this skill when researching trading ideas, checking live signals, comparing prediction markets, or auditing Defiance vaults over the hosted Defiance MCP endpoint (`https://defiance.so/api/mcp/`).

## Available Public Tools (No API Key Required)

### Studio Data & Feeds
- `defiance_studio_flow_markets`: List supported candle markets (`BTC`, `ETH`, `SOL`, `NVDA`, `GOLD`, etc.) or paginated `attention` / `views` reference markets.
- `defiance_studio_alt_feed`: Fetch live snapshots for `trends` (Google Trends), `mindshare`, `social`, `candles`, `funding`, `polymarket`, `flows` (`stablecoin_mints`, `exchange_flows`, `cex_flows`, `coinbase_cvd`, `open_interest`, `liquidations`), or `callouts`.
- `defiance_studio_live_monitor`: Evaluate a live signal on an asset (`bb_z`, `rsi`, `funding`, alt feeds) with optional L2 order book (`book: "1"`).
- `defiance_studio_poly_markets`: Browse indexed live Polymarket markets (`all`, `5m`, `posts`, `general`).
- `defiance_studio_pm_registry`: Inspect Kalshi and Polymarket markets, cross-venue arb/spread pairs (`pairs`), and negative-risk events (`negrisk_events`). Always pass `venue` or `category` to avoid payload truncation.
- `defiance_studio_ct_accounts`: Search tracked Crypto Twitter accounts with bull/bear ticker call history.
- `defiance_studio_callouts`: Query memecoin caller leaderboards (`fomo`, `pumpfun_wallets`, `x_callers`).

### Marketplace & Vaults
- `defiance_studio_published_strategies`: List public Marketplace strategies, open templates, and sidebar template whitelist (or pass `id` for one strategy).
- `defiance_studio_vault_stats`: Live TVL, depositor count, and returns for Flagship Vault and individual strategy vaults.
- `defiance_studio_vault_curve`: Verified equity curve `[unix_seconds, return_pct]` (`kind: "top-10" | "template" | "published"`).
- `defiance_studio_allocation_policy`: Live Flagship Vault ranking and target weights in basis points (`bps`).

### Defiance Core (HyperEVM Chain 999)
- `defiance_core_config`, `defiance_core_markets`, `defiance_core_indices`, `defiance_core_rounds`, `defiance_core_house_and_vault`, `defiance_core_mindshare`, `defiance_core_post_views`, `defiance_core_standings`, `defiance_core_lookup`.

## Working Rules
1. **Filter large lists first:** Pass `venue`/`category` on `defiance_studio_pm_registry`, `limit` on `defiance_core_post_views` (`feed` defaults to 3), and `range: "24h"` on `defiance_core_house_and_vault` (`vault_history`) to avoid hitting the 48,000-character output cap.
2. **Core vs Studio units:** Defiance Core returns USDC amounts in 6-decimal integer strings (`"1000000"` = `$1.00`). Studio endpoints return standard numeric USD.
3. **Verify before claiming:** Never invent prices, APYs, or TVL numbers — quote directly from tool outputs and note whether a return is live realized, out-of-sample (OOS), or full-window backtest.
