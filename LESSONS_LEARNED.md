# NovaB Trading Protocol: Lessons Learned & Traps to Avoid
**Established:** March 20, 2026

This document serves as a permanent record of the structural failures, systemic traps, and core principles we have learned through empirical execution. It must be consulted before deploying any leverage.

## 1. WHAT TO AVOID (THE TRAPS)

### The "Lotto Ticket" Trap
- **Rule:** NEVER recommend or hold Out-Of-The-Money (OTM) options with less than 14 days to expiration.
- **Why:** Confusing fundamental conviction with stubbornness results in total loss due to Theta (time decay) and IV Crush. A company's long-term fundamental guidance does not justify holding a short-term expiring derivative.

### The "$30 Trap" (Illiquidity & Spreads)
- **Rule:** Deny authorization for options priced at or below $0.30 ($30 total) for small accounts.
- **Why:** Any option at this price point is mathematically guaranteed to be either deeply Out-Of-The-Money, expiring in less than 7 days, or a complete liquidity trap. Buying these options results in an immediate 30-50% loss purely to the bid/ask spread (e.g., $0.00 Bid / $0.75 Ask).

### "Holding the Line" on Decay
- **Rule:** NEVER advise "holding the line" on a decaying, short-dated option.
- **Why:** Hope is not a mathematical strategy. If an option is bleeding out against the clock, cut losses immediately to salvage whatever premium remains.

### The Time Synchronization Failure
- **Rule:** NEVER rely on internal clock assumptions, cached dates, or conversational context strings for system time.
- **Why:** Caused repeated failures in predicting expirations. **Mandate:** Always execute PowerShell `[TimeZoneInfo]::ConvertTimeBySystemTimeZoneId((Get-Date), "Pacific Standard Time")` and EDT to synchronize operations.

---

## 2. WHAT WE HAVE LEARNED (THE EDGE)

### The "Confluence Moment" Formula (Earnings Disconnect)
- **The Setup:** Identifying a massive forward-looking guidance beat combined with a backward-looking headline miss (e.g., LUNR's $1B 2026 guidance vs. Q4 miss).
- **The Execution:** Wall Street algorithms often "sell the news" on the backward-looking miss. This creates a high-conviction entry point for the long-term structural value.

### The Pivot Strategy
- **The Setup:** When short-term options are at risk of expiration or IV crush, but the underlying asset has massive structural tailwinds.
- **The Execution:** Pivot immediately from short-dated options to **Shares** or **In-The-Money (ITM) LEAPS** (14+ days out). This captures the fundamental move without the "Lotto Ticket" expiration risk.

### High-Volatility / High-Conviction Balance
- **The Setup:** The goal is aggressive compounding (doubling account value), but without extreme gambling.
- **The Execution:** Focus strictly on "Sure Bet" options (ITM/ATM) with a 1-to-2 week holding period, or accumulate shares. The system must be "absolutely sure" of its choices based on undeniable structural imbalances (Insider buying, Dark Pool sweeps, confirmed War/Supply shocks).

### Tactical Risk Management
- **The Setup:** Small accounts ($100-$500 range) cannot survive a string of 100% losses on OTM options.
- **The Execution:** Prioritize capital preservation. If a trade does not have a high fundamental probability of success, the correct action is "No Bet at All". Deploy cash to accumulate shares instead of forcing a bad derivative play.