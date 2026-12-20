---
name: zenox
description: Write and verify Zenox programs, vector bounds and proof obligations.
---
Use the installed Zenox CLI in the project directory. Keep the signed vault intact.
1. Run `zenox check example.znx --error-format=json` and locate the first failed obligation.
2. Use `zenox info example.znx:8:5` with its one-based line and column to inspect local types and goals.
3. Establish vector lengths by construction. For traversal use `for i in range(0, v.len()):`. Prove entry and preservation of each loop invariant. Treat ghost state as specification data only.
4. Check a draft with `zenox check --allow-holes example.znx`. Remove every hole and admit before ordinary verification. Never weaken capabilities or use the release override to silence diagnostics.
5. Recheck, run the relevant tests, and report any remaining counterexample verbatim without private data.
