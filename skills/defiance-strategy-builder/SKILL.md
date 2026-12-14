---
name: defiance-strategy-builder
description: Build, validate, backtest, and holdout-optimize quantitative trading strategies on Defiance AI Studio using structured 4-block FlowGraphs.
---

# Defiance Strategy Builder & Backtesting

Use this skill when designing, backtesting, or optimizing strategies on Defiance AI Studio (`https://mcp.defiance.so/mcp` with an API key from **defiance.so → Settings → API keys**).

## 4-Block FlowGraph Architecture

Every Studio strategy composes cleanly out of four blocks:
1. **Data (`data-*`)**: Raw price candles, funding rates, order-book / CVD flows, Meteora DLMM pools, Polymarket/Kalshi odds, Google Trends, Mindshare, or X social feeds. Multi-asset universes live on the `Data` block.
2. **Model (`model-*`, optional)**: Causal statistical/ML or quoting models (Ridge, OLS, Logistic, EMOS, Kalman, GARCH, Hawkes, OU, Cross-Venue, Kelly, Avellaneda-Stoikov, Custom Formula).
3. **Strategy (`strat-*`)**: Explicit signal rule (`Metric + Process + Window`) or single-side cross-sectional rank (`rank_top` / `rank_bottom`). For Long/Short baskets, wire two branches from `Data`: one `rank_top -> Buy` and one `rank_bottom -> Sell`.
4. **Order (`act-*`)**: Execution action (`Long (Buy)`, `Short (Sell)`, `Close Position`, or `Two-Sided Maker`).

## Recommended Workflow

1. **Discover available feeds & assets first**
   - Call `defiance_studio_flow_markets` and `defiance_studio_alt_feed` (or `defiance_studio_published_strategies` to inspect existing open-source templates).
2. **Draft or edit a FlowGraph**
   - Use `defiance_studio_research_chat` to propose a structured FlowGraph from a plain-English thesis, or construct/edit the JSON directly.
   - If modifying an existing template, **remove `templateId`** from the FlowGraph before calling `defiance_studio_backtest`, otherwise Studio may return the cached template receipt instead of replaying your edits.
3. **Validate before backtesting**
   - Run `defiance_studio_validate_strategy` to confirm non-empty nodes, unique node IDs, valid edges, and Data + Order coverage.
4. **Run a backtest and inspect `executedRule`**
   - Call `defiance_studio_backtest` with `{ flow, detail: "summary" }`.
   - Always check `executedRule` in the response before summarizing results (especially if using `prompt` mode, which maps to fixed fast-path families).
   - If the job returns `status: "queued"`, poll `defiance_studio_backtest` with `{ id }` until complete.
5. **Check rolling adaptability and out-of-sample robustness**
   - Run `defiance_studio_validate_strategy` to grade rolling chronological fold consistency and Bull/Chop/Bear regime adaptability (catching single-quarter luck and recent structural decay).
   - Run `defiance_studio_walkforward` to run broken-down rolling Train → Embargo → Test folds comparing Adaptive Walk-Forward OOS against Frozen Baseline OOS and IS-to-OOS Sharpe retention.
   - Run `defiance_studio_optimize` with `splitMode: "chronological"` (`frozen-winner-v1` holdout) to verify whether parameter gains survive strictly chronological out-of-sample testing with realistic fees and slippage.
   - Never claim profitability from an in-sample curve alone or a tiny trade sample (`closed < 10`).
6. **Save tested results**
   - Use `defiance_studio_tested` (`action: "save"`) or `defiance_studio_strategy` to persist promising versions to the user's account.
