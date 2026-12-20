# Zenox Guard

Guard reviews an offline project snapshot. It verifies the target vault with Zenox, checks the installed module bytes against the snapshot lockfile and looks for unsafe output. It never runs the target's business program.

## First audit

Follow [local package setup](../README.md). From the repository root run the following commands.

~~~sh
zenox run software/zero_trust_vault_auditor/main.znx
zenox run software/zero_trust_vault_auditor/main.znx -- verify
zenox run software/zero_trust_vault_auditor/main.znx -- history
~~~

A fresh sample prints `Scan 1 ALLOW | 2 files | 0 findings` and a journal head. Open `report.html` or read `report.md` in this directory. Each finding includes a category, path and one-based line. Line zero identifies a package-level issue.

| Command | Behaviour |
|---|---|
| `scan` or no arguments | Verify the snapshot and append a report. A finding produces a DENY report. |
| `check` | Do the same scan and return a failing exit status unless the decision is ALLOW. Use in CI. |
| `verify` | Check the ledger chain and both latest report digests. |
| `history` | Show timestamps in epoch milliseconds, decisions and journal hashes. |
| `restore` | Regenerate both latest reports from the verified journal, then verify them. |

## Review a different snapshot

1. Work on a disposable copy of this tool. Keep its signed outer vault, previously trusted package installations, and an unmodified copy of `project/audit_probe.znx`. The probe is a single comment. Guard connects to the fixed local MCP server and requests only the native vault resource.
2. Replace the sample content under `project/` with a read-only snapshot. Keep the probe at that exact path. Include a signed `leakage.fing`, `zenox.lock` and extracted package source directories under `project/packages/NAME/`. Include an empty JSON object as the lockfile if there are no packages. Never copy private keys. Do not scan a live, writable adversarial tree.
3. Obtain the approved vault fingerprint independently from the project owner. Put the lowercase SHA3-256 of its UTF-8 bytes with CRLF normalized to LF in `approved.sha3` outside the snapshot. Protect this file and the application against changes. A self-signed replacement alone cannot satisfy this check.
4. Run `check`. A failed vault or invalid input stops the scan. Prior reports may still exist. Only accept the latest successful run and record its journal head independently.

The digest calculation hashes the compact JSON object mapping sorted top-level `.znx` module filenames to LF-normalized source, matching Zenox package hashing. `DIGEST` marks missing or changed code. `UNLOCKED` marks undeclared package directories. Review the lockfile itself against a trusted revision. A changed lock and matching changed sources require independent review.

The scanner traverses up to 24 directory levels through the Zenox filesystem API. It reads visible UTF-8 Zenox, Python, JavaScript, JSON, TOML, YAML, INI, configuration and text files. Protected paths, links, manifests and the probe are excluded. `SECRET` marks likely literal credentials. `PII` marks obvious sensitive names and simple aliases reaching output calls. These are conservative lexical checks. They may miss indirect flows or flag safe code. Run the normal compiler checks as well. Reports omit source lines but disclose filenames. Keep them private.

The SQLite file `audit.db` stores the event, digests, paths, findings and decision in a balanced hash-chained posting. Export the displayed head to a trusted system to detect a full rollback. The local journal cannot independently authenticate its own replacement.
