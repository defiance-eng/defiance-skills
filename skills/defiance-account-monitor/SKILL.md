---
name: defiance-account-monitor
description: Monitor Defiance Core balances, open positions, Studio live runs, EOD reviews, and Dee autotrade proposals safely using an API key.
---

# Defiance Account & Live Run Monitoring

Use this skill when inspecting a user's live portfolio, active strategy runs, venue positions, or Dee autotrade proposals via `https://defiance.so/api/mcp/` with an authenticated API key.

## Tools

- `defiance_core_account`:
  - `view: "account"`: Core USDC balances and open positions (amounts are 6-decimal base units: `"1000000"` = `$1.00`).
  - `view: "session"`: Active API key / wallet session metadata and expiry.
  - `view: "dee_state"`: Current Dee autotrade status and active plan.
  - `view: "dee_runs"`, `dee_run_trades`, `dee_run_events`: Historical Dee runs and fill logs.
- `defiance_studio_account`:
  - `view: "hosted_agents"`: Active hosted runs, budgets, realized/unrealized P&L, and wallet balances.
  - `view: "live_status"`: Configured execution venues and pod regions.
  - `view: "live_positions"`: Current open positions across connected venues.
  - `view: "eod_reviews"`, `data_health`, `return_status`, `mm_run_status`, `tested`.
- `defiance_dee_chat`: Ask Dee a question or request a plan proposal (read-only; never executes automatically).
- `defiance_dee_replay`: Simulate what a proposed Dee plan would have returned over the last 24 hours of recorded prices.

## Security & Operational Guardrails
1. **API keys cannot withdraw funds:** Defiance API keys from **Settings → API keys** are strictly unable to withdraw or move capital out of the account.
2. **Never ask for or store wallet private keys:** Only use `0x...` API keys passed via `Authorization: Bearer 0x...`.
3. **Never echo full API keys** in chat replies, logs, or committed files; refer to keys by their masked hint (`0xabcd***1234`).
4. **Hosted HTTP MCP is read & research safe:** Remote HTTP never executes unconfirmed live capital actions.
