# Eight runnable Zenox applications

Use Zenox 1.5.1 on PATH. Keep the signed demo manifest, `.zenox/approvals/` and all eight scripts together. The Python bridge also needs a local Python 3 installation. Start at the repository or complete bundle root.

~~~sh
zenox run examples/flagships/verify_all_flagships.znx
zenox explain examples/flagships/07_tamper_proof_approval_workflow.znx
zenox build examples/flagships/03_offline_field_pwa.znx --target pwa -o orchard
~~~

The runner executes the application bodies together in numerical order. Run any row separately with `zenox run examples/flagships/<filename>`. The first script starts the eighth as a child over stdio. Serve the exported orchard directory on localhost or HTTPS, click **Run**, wait for the service worker, then reload offline.

| Program | What to look for | Expected output |
| --- | --- | --- |
| [01 safe mcp agent](01_safe_mcp_agent.znx) | Discover a desk tool, ask about refunds, redact a synthetic token and check `why` on the returned evidence. | `Desk [private] refund window verified True` |
| [02 auditable trade ledger](02_auditable_trade_ledger.znx) | Keep USD and EUR in separate books. Check the settlement clause and invariant, verify both journals and verify a proof about the USD range. | `Balanced USD and EUR books. USD reserve proof accepted.` |
| [03 offline field pwa](03_offline_field_pwa.znx) | Merge two phones’ inspection counts twice. A point outside the orchard is excluded and the repeat merge adds nothing. | `Inspections in zone 3` |
| [04 zero trust pypi bridge](04_zero_trust_pypi_bridge.znx) | Convert JSON coordinates to a distance with allowlisted Python modules. Build the response with the Zenox `http_mock` package. | `Dispatch 200 15 km` |
| [05 quantum medical vault](05_quantum_medical_vault.znx) | Seal and reopen a synthetic identifier. Only the redacted label is displayed. This teaching example carries no HIPAA certification. | `Protected intake [patient]` |
| [06 deterministic flight controller](06_deterministic_flight_controller.znx) | Recover from a missing sample, estimate speed and clamp the PID correction. This is a simulation, unsuitable for aircraft control. | `Simulated speed 22 bounded correction 5` |
| [07 tamper proof approval workflow](07_tamper_proof_approval_workflow.znx) | Send a purchase through review and check two detached approvals before release. Removing either signature prevents execution. | `Purchase Released 750` |
| [08 local rag knowledge engine](08_local_rag_knowledge_engine.znx) | Populate a local SQLite index, retrieve one document and score its grounding against the reference. This also supplies the MCP tool used by 01. | `A refund takes seven days. Grounded 1` |

## Test what gets refused

Work in a disposable copy. Change the desk output to `print(desk_token)` and run `zenox check` on that script. Expect `Sensitive value at output boundary`. A direct print of the synthetic patient code fails the same check. Requesting `pyimport os` with `@require(py_allow=["os"])` conflicts with the supplied vault and yields a security violation.

Zenox 1.5.1 expresses km/h as `90.0<km> / 1.0<h>` and m/s as `25.0<m> / 1.0<s>`. Adding these two expressions directly produces `UnitMismatchError`. Convert the magnitudes explicitly before comparing them. The trade proof checks a committed range. It cannot verify the source of the funds. The two purchase approvals bind the example program and the argument 750. Never reuse demonstration identities for real approvals.

## One task, four approaches

For a receipt, add 0.10 and 0.20 exactly. In each version the check must pass before the receipt is released.

| Task | Zenox 1.5.1 | Python / Node.js | C | Nim |
| --- | --- | --- | --- | --- |
| Limit a tool to local data | Narrow the signed vault with `@require(net=false)` | Isolate the process or configure runtime permissions | Apply an OS sandbox or broker | Restrict the host process or use a broker |
| Keep a credential out of output | `@secret` plus a checked redactor | Use a wrapper, logging filter or static analysis | Track buffers and audit output functions | Use distinct types and output hooks |
| Add exact amounts | Decimal operators and currency checks | Python Decimal or JS BigInt minor units | Checked integer minor units | Checked integer minor units or a decimal library |
| Check a < 1 ms target | Run the [timing proof](https://github.com/ExnonArch/Zenox/blob/main/proofs/02_rust_speed_benchmark.znx) | Time the same algorithm after warmup | Time an optimized build | Time a release build |
| Review the same source across machines | The examples use one indented call style and a packaged CLI | Agree on interpreter versions, packages and formatters | Pin the compiler, flags and platform headers | Agree on call syntax and pin the backend toolchain |

~~~znx
price = std.decimal.new("0.10") + std.decimal.new("0.20")
guard(price == std.decimal.new("0.30"), "Receipt mismatch")
print("ready")
~~~

~~~python
from decimal import Decimal
if Decimal("0.10") + Decimal("0.20") != Decimal("0.30"):
    raise ValueError("Receipt mismatch")
print("ready")
~~~

~~~js
// Node.js, integer cents
if (10n + 20n !== 30n) throw Error("Receipt mismatch");
console.log("ready");
~~~

~~~c
#include <stdio.h>
int main(void) {
    if (10LL + 20LL != 30LL) return 1;
    puts("ready");
}
~~~

~~~nim
if 10'i64 + 20'i64 != 30'i64:
  quit("Receipt mismatch")
echo "ready"
~~~

The result is `ready`. The small integer examples assume one currency and two decimal places. A real ledger also needs overflow checks, rounding rules and audit records. Python, Node.js, C and Nim can implement these workflows. Combining a signed permission policy, information-flow checks, a local tool server and an audit trail takes additional integration. The timing proof uses fast doubling and a separate loop. Its millisecond counter can report zero for a short interval. Run it on your hardware before drawing a performance conclusion.

[Practice the individual techniques](../../learning/)
