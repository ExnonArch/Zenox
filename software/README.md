# Software built with Zenox 1.5.1

| Tool | Run from the checkout root | What to inspect |
|---|---|---|
| [Zenox Guard](zero_trust_vault_auditor/) | `zenox run software/zero_trust_vault_auditor/main.znx` | A signed project scan, an audit ledger, and HTML and Markdown reports |
| [Zenox TradeLedger](sovereign_trade_erp/) | `zenox run software/sovereign_trade_erp/main.znx` | A two-currency dispatch simulation, inventory forecast and local reserve proof |

The applications and their reusable modules are Zenox source. Both use the released native 1.5.1 runtime. They need a writable workspace with SQLite support. Guard also needs the same trusted `zenox` binary on PATH for local MCP. Neither application needs a remote service or an API key.

## Local package setup

Start in a clean, trusted checkout containing `packages/`, `software/`, `proofs/` and `learning/`. An existing 1.5.1 installation already includes nine libraries. Install these four additions once from this checkout, using the bare names to select the local, signed copies.

~~~sh
zenox --version
zenox pkg install audit_report
zenox pkg install env_guard
zenox pkg install cli_table
zenox pkg install invoice_kit
zenox run software/zero_trust_vault_auditor/main.znx
zenox run software/sovereign_trade_erp/main.znx
~~~

The package manager verifies signatures and records the selected dependencies in a local `zenox.lock`. The supplied application vaults pin the exact library versions and SHA3 digests. Keep the original manifests and the Guard sample tree together. An unexpected signature failure is a reason to stop and check the copy. Never disable signature verification for these examples.

Each CLI uses `--` before application arguments. Append `-- help` to see commands without creating a database. Use fresh working copies and one writer at a time. Back up the databases and store trusted journal heads outside the application directory. Do not publish live data, reports, credentials or signing keys. These tools are designed for local operators. Production use needs access control, independent backups and review of business rules for your deployment.

## Read the modules

- [env_guard](../packages/env_guard/lib.znx) classifies likely exposed credentials and sensitive output.
- [audit_report](../packages/audit_report/lib.znx) renders escaped HTML and Markdown findings.
- [invoice_kit](../packages/invoice_kit/lib.znx) checks identifiers, quantities, minor-unit calculations and posting pairs.
- [cli_table](../packages/cli_table/lib.znx) formats bounded terminal columns.

Practice with [official packages](../learning/07_official_libraries/) or [combined workflows](../learning/08_real_world_patterns/). The [six proofs](../proofs/) exercise the same runtime. Run the automated checks in the engineering checkout with `python -m pytest -q tests/test_software_and_proofs.py`.
