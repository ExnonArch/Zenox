# Zenox TradeLedger

TradeLedger reserves stock, records settlement and checks dispatch coordinates. It keeps separate bank and sales accounts for USD and EUR. Amounts are integer cents and quantities are whole units. No implicit exchange rate is applied.

## Demo and live data

Follow [local package setup](../README.md). Run `zenox run software/sovereign_trade_erp/main.znx` to seed a separate `demo.db` on first use. The example ships three units and reserves four more. It shows USD 2550, EUR 3600, 43 units available, an estimate of 3.5 units, and a verified USD reserve interval. Repeating it reads the same journal.

Commands after `--` use `trade.db`. Run this sequence once in a fresh working copy from the repository root.

~~~sh
zenox run software/sovereign_trade_erp/main.znx -- stock ROPES 10
zenox run software/sovereign_trade_erp/main.znx -- order T1 ROPES 2 EUR 875
zenox run software/sovereign_trade_erp/main.znx -- pay T1
zenox run software/sovereign_trade_erp/main.znx -- ship T1 31.5 74.3
zenox run software/sovereign_trade_erp/main.znx -- status T1
zenox run software/sovereign_trade_erp/main.znx -- balances
zenox run software/sovereign_trade_erp/main.znx -- forecast ROPES
zenox run software/sovereign_trade_erp/main.znx -- reserve EUR 1500 2000
zenox run software/sovereign_trade_erp/main.znx -- history
~~~

The status line reads `T1 Shipped ROPES 2 EUR 1750 cents`. The forecast reports eight available. `history` prints chronological JSON events within the normal CLI output frame.

| Action | Accounting effect |
|---|---|
| `stock SKU QTY` | Increase available stock against units received. Repeating this command records another delivery. |
| `order ID SKU QTY USD\|EUR UNIT_CENTS` | Reserve available stock for a new order. The last argument is a unit price. |
| `cancel ID` | Return an unpaid reservation to available stock. |
| `pay ID` | Debit bank and credit sales once for the order currency. This records an externally confirmed payment. |
| `ship ID LAT LON` | Move paid stock from held to shipped after the zone check. |
| `forecast SKU` | Estimate the next gross order quantity using exponential smoothing with weight 0.5. Cancellations count as prior requests. |
| `reserve CURRENCY LOW HIGH` | Generate and verify a local zero-knowledge range proof on the recorded bank balance. The result does not attest to external bank funds. |

Use identifiers of 1–40 ASCII letters, digits, underscores or hyphens. Quantities and unit prices range from 1 to 1,000,000,000. The sample dispatch rectangle spans latitudes 31–32 and longitudes 74–75. Replace it with reviewed coordinates and a tested boundary policy before operational use. It makes no customs determination.

Each successful mutation commits its structured event and both entries in one SQLite-backed ledger posting. Replaying events reconstructs the order machine. A unique posting sequence prevents conflicting writes at the same journal position. Use a single writer, check status before retrying an interrupted command, and reconcile stock receipts manually. Keep backups and trusted journal heads off-device. The journal is plaintext. Protect it at the operating-system level. Plan archival as journal scans grow. This local tool does not file taxes, initiate bank transfers or manage user identities.
