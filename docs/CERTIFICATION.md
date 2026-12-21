# Zenox enterprise evidence and certification reference

## Parallel computing in Zenox, Mojo, Codon and CUDA

| Decision | Zenox 1.6.3 | Mojo | Codon | CUDA |
| --- | --- | --- | --- | --- |
| Where does work run? | CPU tiles and scoped workers on Windows, Linux, macOS and ARM64 Termux. The offline Wasm runtime schedules callbacks serially. | CPU and GPU kernels on [supported targets](https://docs.modular.com/mojo/) | [Native Python compilation](https://github.com/exaloop/codon) with parallel loops | [NVIDIA GPU kernels](https://docs.nvidia.com/cuda/cuda-programming-guide/) plus a host application |
| Who grants access? | The signed ML-DSA-65 vault limits what each @require declaration can request. | Apply host and process permissions | Set deployment and Python permissions | Set host and device permissions |
| How do I reuse Python? | Import signed .znx packages or opt into individual Python modules with pyimport on native hosts. | [Import Python modules](https://docs.modular.com/mojo/manual/python/) using an installed interpreter | Call CPython for unsupported modules | Use host bindings such as CUDA Python |
| What ships commercially? | The CPU path needs no GPU SDK. Check the distribution licenses and any imported dependencies. | Review [component licenses](https://github.com/modular/modular) | Review the [compiler and runtime licenses](https://github.com/exaloop/codon) | Review the [toolkit redistribution terms](https://docs.nvidia.com/cuda/eula/index.html) |

## Run a batch without a GPU

~~~znx
a = [[1,2],[3,4]]
v = std.tensor.view(a,1,1)
print(std.tensor.sum_axis(v,1)[0] == 7)
print(std.parallel.fused_reduce([1,2,3],fn(x) => x*2,fn(x) => x>2,0,fn(a,b) => a+b))
~~~

~~~output
True
10
~~~

Both std.simd and std.tensor offer batch_dot and batch_cosine on corresponding rows, sum_axis on axis 0 or 1, and matmul_tiled with 64-element tiles. A native view reads an immutable slice of the recorded input. Use @fast_math: around a floating-point kernel to permit fused multiply-add rounding. Decimal money and ledger entries retain exact arithmetic.

std.parallel.map_chunks passes a list to each callback. For ordered work, create s = std.parallel.stream(), queue s.enqueue(fn(x) => x+1,[4]) and call s.sync() in the same budget scope. Native workers start on enqueue. Sync joins the jobs in submission order. In the browser, callbacks run sequentially. The Python bridge is native only. Approved Python modules reuse separate child processes for one evaluator session. Grant access only to trusted modules. Process separation does not sandbox arbitrary Python extensions.

[Lessons 36–57](https://github.com/ExnonArch/Zenox/tree/main/learning/07_official_libraries) cover the new signed packages. Use jwt_kit for HS256 with a high-entropy key of at least 32 bytes and a trusted clock. Check audience and issuer in your application. Use uuid_kit for random v4 and timestamped v7 identifiers. Seeded variants are for reproducible fixtures. toml_lite reads nested and inline tables, arrays of tables, comments and multiline values. cron_parser uses numeric five-field UTC schedules. markdown_lite escapes raw HTML and supports headings, quotations and tilde code blocks. qr_matrix supports QR-L versions 1–40 with alphanumeric and UTF-8 byte encoding, mask 0 and SVG or ASCII output. url_router matches static and parameterized paths and ASCII percent escapes. Keep the returned state for rate_limiter and cache_lru. graph_algo handles weighted adjacency maps. semver_kit compares versions and solves comparator, caret, tilde and alternative ranges.

## Run your first workflow

Try [two local applications](https://github.com/ExnonArch/Zenox/tree/main/software/). Zenox Guard checks project signatures and package hashes. TradeLedger records stock movements and settlements in SQLite. Follow the [four-package setup](https://github.com/ExnonArch/Zenox/blob/main/software/README.md), then try the [combined exercises](https://github.com/ExnonArch/Zenox/tree/main/learning/08_real_world_patterns/).

Try [362 short lessons](https://github.com/ExnonArch/Zenox/tree/main/learning/) or [eight flagship applications](https://github.com/ExnonArch/Zenox/tree/main/examples/flagships/). From the folder containing both directories, run `zenox run learning/01_basics/01_ticket.znx` to calculate a train fare, then `zenox run examples/flagships/verify_all_flagships.znx` to exercise the signed examples. Each program includes its expected output.

The tutorial tests compare CLI output with every annotated result. They also check refusal of unredacted output, unapproved Python access, mixed velocity units and missing quorum signatures. Mesh uses two local processes and temporary signing keys. The medical data and flight readings are synthetic. These runs establish example behaviour only.

This guide shows how to collect evidence from one Zenox project. A report describes an observed configuration and local run history. It does not certify an organization, establish the effectiveness of controls over time, or determine whether a model is safe.

## Lesson 0 — Decide what evidence to collect

Start with a single known input and an expected result. In the [complete guide](ZENOX_COMPLETE_GUIDE.md), follow an invoice through `std.decimal` and verify the rounded total. For a `znx.rag` answer, retain the approved document identifiers separately from the text. For `std.tensor.train_step`, preserve the dataset version, random seed and loss history. For a `swarm`, review the voting threshold and record who approves the action. For each `.znxpkg`, retain the publisher pin alongside the authorized capability bounds. An event log alone cannot demonstrate that these decisions were correct.

## 1. Prepare a test project

Use a new directory for this tutorial. Leave existing signed manifests unchanged. Run `zenox vault keygen` and edit the local `leakage.fing` before signing. This minimal example disables user filesystem access, networking and shell execution.

```toml
[vault]
allow_tee = true
allow_fs = "none"
allow_net = false
allow_shell = false
```

Run `zenox vault sign` and `zenox vault verify --trusted-key vault_owner.pk`. For an independent review, obtain the trusted owner public key through a separate authenticated process. Keep `vault_owner.sk` private.

Save this program as `example.znx`.

```znx
@require(tee=True, fs="none", net=False, shell=False)
print(znx.tee.status().mode)
trace:
    sealed = znx.tee.seal({"invoice": 17, "approved": True})
    invoice = znx.tee.unseal(sealed)
    evidence = why(invoice)
    print(invoice.approved)
```

The program prints `software` and `True`. The native runtime requires an explicit `@require(tee=True)` and `[vault].allow_tee = true`. Solo Mode, `gain_access` and a `restrict` block cannot substitute for these grants. A child scope can revoke access with `with restrict(tee=False):`. A Python CLI run with TEE enabled uses the native host to keep key handling in one implementation.

## 2. Understand the software trust boundary

The built-in provider runs on the host CPU and reports `hardware_backed=false`. It offers no CPU enclave, measured boot, remote hardware trust chain, or protection from a compromised OS, an administrator, or code with access to the same account. A verifier requiring hardware evidence must reject these quotes. Treat a grant as permission to use that vault's software cryptographic identity. Review all allowed code, including imports and subprocess bridges, before granting access.

* `znx.tee.status()` reports the provider, algorithms, signed status and policy fingerprint.
* `znx.tee.seal(value)` authenticates and encrypts a JSON value with AES-256-GCM, a fresh 96-bit OS nonce and the policy identity as associated data. Store the returned `znxseal1:` string unmodified. `znx.tee.unseal(blob)` verifies authentication before decoding. There is no replay counter. A valid older blob can still be opened under the same identity.
* The software provider creates a separate account secret in `~/.zenox/tee-v1.sk` on first seal or quote. The host manages this file, outside program filesystem permissions. HKDF-SHA-256 separates signing and sealing material. The provider never reads the owner's signing secret. Protect this software secret from other users and backup exposure. Losing it prevents recovery. Re-encrypt under the intended policy before retiring a key or changing the vault.
* The signed identity covers the canonical vault payload, including its owner key, excluding the signature itself. Re-signing an unchanged policy preserves access. A changed policy, owner, or host key changes the derived identity. Unsigned development vaults also bind to the canonical project directory. Exclude unsigned projects from production trust.
* Unsealed contents exist in process memory. Keep secrets out of printed output and full in-memory `why()` trees. The audit log exports only projected event metadata.

## 3. Challenge and verify

A verifier creates a fresh unpredictable nonce. Pass the received string to `znx.tee.attest(nonce)` (1–1024 UTF-8 bytes). Serialize the result with `std.json.stringify`. The outer object includes base64 `payload`, `public_key` and `signature`. Pin the attestation public key out of band, independently of the signed vault owner. Verify the ML-DSA-65 signature on the exact decoded payload before interpreting its claims. Do not sign or verify a reserialized copy. The following verifier uses the Python reference installation's `pqcrypto` library.

```python
import base64
import hashlib
import json
from pqcrypto.sign import ml_dsa_65

def verify_software(quote, pinned_pk, nonce, expected_runtime, expected_vault):
    decode = lambda field: base64.b64decode(quote[field], validate=True)
    raw = decode("payload")
    if decode("public_key") != pinned_pk or not ml_dsa_65.verify(pinned_pk, raw, decode("signature")):
        raise ValueError("Untrusted software signature")
    claims = json.loads(raw)
    expected = {
        "format": "zenox-software-quote-v1", "algorithm": "ML-DSA-65",
        "mode": "software", "hardware_backed": False, "signed_vault": True,
        "nonce": nonce, "vault_id": expected_vault,
        "public_key_sha3_256": hashlib.sha3_256(pinned_pk).hexdigest(),
        "runtime_sha3_256": expected_runtime,
    }
    if any(claims.get(k) != v for k, v in expected.items()):
        raise ValueError("Quote policy mismatch")
    return claims
```

Expire outstanding challenges and consume each nonce once. The executable hash covers the running image on disk. For the CLI it does not identify the input script. An embedded native program includes its attached program data. A software signer cannot establish host integrity on its own. See the [IETF attestation architecture](https://www.rfc-editor.org/rfc/rfc9334.html), [FIPS 204](https://csrc.nist.gov/pubs/fips/204/final) and [NIST GCM guidance](https://csrc.nist.gov/pubs/sp/800/38/d/final).

## 4. Collect a report

```sh
zenox run example.znx --provenance provenance.json
zenox audit-report --standard soc2 --trusted-key vault_owner.pk --out review.json
zenox audit-report --standard iso27001 --provenance provenance.json --out review.html
zenox audit-report --standard ai-safety --out safety.json
```

The report command never executes project code. It accepts `--manifest FILE`, defaults to the nearest active manifest and defaults to `soc2`. The `.html` report is offline and script-free. The JSON output uses schema `zenox-audit-v1`. Keep the manifest, release digest, owner pin, log and report together in a protected review archive. Give each run a unique log filename to retain earlier records.

| Evidence | What to inspect |
|---|---|
| Vault | Check `signature`, `owner_pin_supplied`, policy digest and effective ceilings. Without a trusted pin, verification checks the key supplied by the manifest. Environment and MCP configuration are summarized to avoid exposing credentials. |
| Dependencies | Each declared component includes its pinned version, SHA3-256 and installed integrity result. Use `zenox sbom --format cyclonedx` for a separate inventory. The vault signature excludes dependency entries. |
| Provenance | Explicit `--provenance FILE.json` takes priority. Otherwise the report looks beside the manifest for `.zenox/provenance.json`, then `provenance.json`. No log means “not collected”. A log contains IDs, event categories, causal parents, timestamps, locations and completion metadata. The digest fingerprints the observed bytes. The log is unsigned, so independently retain and authenticate it. |
| Findings | Invalid signatures, mismatched logs and failed component checks return a nonzero exit code. Review any saved failure report. An unsigned development manifest produces findings. A successful exit only means the evidence collection and integrity checks completed. |

### Review scope by standard

* [SOC 2](https://www.aicpa-cima.com/resources/landing/system-and-organization-controls-soc-suite-of-services) maps access, operations and change management to technical evidence. Review access approvals, monitoring, change tickets and the observation period separately with the auditor.
* [ISO/IEC 27001](https://www.iso.org/standard/27001) maps access controls, logging and cryptography to review prompts. Retain the organization’s scope, risk assessment, statement of applicability, training records and audit results.
* [AI safety and NIST AI RMF](https://www.nist.gov/itl/ai-risk-management-framework) highlights authority, evaluation evidence and monitoring. Inspect traces against an approved task, threat model and evaluation plan. Test model behavior, bias, failure recovery and human oversight separately.

## 5. Reproduce performance and containment measurements

Run `python benchmarks/compare.py --zenox dist/native/zenox.exe --runs 5 --iterations 5000 --out comparison.json` on Windows. On Linux or macOS substitute the native executable path. The runner checks equal integer results, alternates execution order and reports raw samples. Read [the methodology](../benchmarks/README.md) before interpreting results.

## 6. Licensing and governance

Zenox project metadata continues to declare [Apache-2.0](../LICENSE-APACHE). [LICENSE-MIT](../LICENSE-MIT) contains the MIT text for components offered under those terms. Check the applicable component's license and preserve its notices. The presence of both reference texts alone does not relicense third-party code. See the [Apache Software Foundation](https://www.apache.org/licenses/LICENSE-2.0) and [OSI MIT text](https://opensource.org/license/mit). Neither license certifies security, operational controls or fitness for a regulated workload.

## 7. Verify the 1.6.3 packages

Record the package checksum, guest or host OS, architecture, command, output and exit status together. Look for the exact banner Zenox 1.6.3. Check a hello program, the signed project vault, the compiler fixed point and the six launchers separately. Reinstall over the same prefix, count registrations and uninstall with a disposable home containing sentinel user files.

The Windows release host has no running WSL distribution or Docker engine. Its local Linux test uses a Debian x86-64 guest with a real Linux kernel under QEMU software emulation. This exercises the Debian package and the tar installer, including the GUI smoke tests under Xvfb. Timing measurements under emulation do not predict native performance.

The macOS job uses a separate Apple Silicon Mac. Record whether an Intel slice ran through translation or was only inspected. A universal binary header alone says nothing about runtime behavior. A successful local installation does not establish Apple notarization or external certification.

## 24 • Verified field exercises for Zenox 1.6.3

Use an empty project folder and run each card independently. Copy the code into Zenox Shell and press Ctrl+Enter, or save it as demo.znx and run `zenox run demo.znx`. The output blocks show the printed lines inside the CLI dividers. Change one input and predict the new result before running it again.

### Read a small order

A variable names a value. `type` identifies the value and an f-string embeds an expression. The two conditional spellings can share a chain. `map` calls the lambda once per item.

```znx
city = "Lahore"
prices = map([4, 6], fn(n) => n * 2)
for price in prices:
    if price < 5:
        band = "small"
    elif price < 10:
        band = "medium"
    else if price < 20:
        band = "large"
    else:
        band = "bulk"
    print(f"{city} {price} ({type(price)}) {band}")
```

```output
Lahore 8 (int) medium
Lahore 12 (int) large
```

### Decide when to release resources

Each scope has its own cleanup stack. A function runs deferred actions on exit and the script runs its actions last, in reverse registration order.

```znx
defer print("close")
def work():
    defer print("release")
    print("process")
work()
defer print("flush")
```

```output
process
release
flush
close
```

### Name an ID once

An interface sets a contract. `Key` resolves through `ItemId` to `int`, so the record satisfies it. Quoted and unquoted goal names use the same scoring rules. Reward adds to utility.

```znx
type ItemId = int
type Key = ItemId
interface Measurable:
    node_id: int
schema SensorNode(Measurable):
    node_id: Key
goal maximize_efficiency:
    utility state + 1
goal "quoted_goal":
    utility state + 1
print(SensorNode(42).node_id, maximize_efficiency(1) == 2, quoted_goal(1) == 2)
```

```output
42 True True
```

### Keep custom operators pure

`__add__`, `__sub__`, `__mul__`, `__div__` and `__eq__` receive the right operand unchanged. A method can bind temporary values and call deterministic math. Keep file access, remote calls and random draws outside the method.

```znx
schema Length:
    cm: int
    def __add__(self, other):
        return Length(self.cm + other.cm)
    def __sub__(self, other):
        return Length(self.cm - other.cm)
    def __mul__(self, n):
        size = self.cm * n
        return Length(size)
    def __div__(self, n):
        part = std.math.floor(self.cm / n)
        return Length(part)
    def __eq__(self, other):
        return self.cm == other.cm
ribbon = (Length(10) + Length(4) - Length(2)) * 3
print(ribbon.cm, ribbon / 2 == Length(18))
```

```output
36 True
```

### Choose a representation for prices

Construct decimals from strings to preserve decimal digits. A fixed-point value has a bounded integer representation. The optional second argument selects decimal places. Formatting can suppress trailing zeros, so compare the numeric values.

```znx
price = std.decimal.new("12.50") * 4 + std.decimal.new("18.25") * 2
print(f"{price:.2f}", price == std.decimal.new("86.50"))
print(std.fixed.to_str(std.fixed.new(12.5)))
print(std.fixed.to_str(std.fixed.new(12.5, 4)))
```

```output
86.50 True
12.5
12.5
```

### Check the spread and distance

`std.stats.std` and `std.stats.stdev` both report population standard deviation. The two readings are each one unit from their mean. Use `std.spatial.distance_3d` for two three-coordinate points.

```znx
xs = [1, 3]
print(std.stats.mean(xs), std.stats.std(xs), std.stats.stdev(xs))
print(std.math.sqrt(25), std.spatial.distance_3d([0,0,0], [3,4,0]))
```

```output
2.0 1.0 1.0
5.0 5.0
```

### Try a reproducible observation

`std.prob.normal(mean, std_dev)` draws a sample. A zero deviation makes this example reproducible. `std.neuro.lif_step(v, i, threshold, decay)` advances a neuron one step. `std.bio.gc_content` returns a fraction.

```znx
print(std.prob.normal(2, 0) == 2)
print(std.neuro.lif_step(0, 2, 1, 0.9).spike)
print(std.bio.gc_content("ACGT"))
```

```output
True
True
0.5
```

### Plan a delivery

`std.plan.htn(tasks, methods, state)` accepts one root or a list. A flat expansion orders actions. Nested lists offer alternative decompositions. An empty expansion marks a leaf. Without tools, planning returns the action names and leaves state untouched. Both descriptions below yield `pack,ship`.

```znx
flat = std.plan.htn("deliver", {"deliver":["pack","ship"]}, {})
choices = std.plan.htn(["deliver"], {"deliver":[["pack","ship"]], "pack":[], "ship":[]}, {})
print(join(flat.actions, ","))
print(join(choices.actions, ","))
```

```output
pack,ship
pack,ship
```

### Compare a path with a decision

A* returns a path. MCTS returns a chosen action. The goal scores each simulated state. `always` checks every step, `eventually` requires a hit, and `until` checks the precondition up to the target.

```znx
@require(net=false, fs="none", shell=false)
goal Gain:
    utility state * 2
    reward 1
print(Gain(3) == 7)
best = simulate(branches=2, depth=3):
    always(step < 3)
    eventually(step == 2)
    until(step < 2, step == 2)
    score(Gain(step + branch), step + branch)
print(best == 3)
path = std.plan.astar(0, fn(s) => s == 4, fn(s) => [s+1], fn(s) => 4-s)
print(path == [0,1,2,3,4])
choice = std.plan.mcts(0, fn(s) => [1,2] if s < 1 else [], fn(s,a) => s+a, Gain, 16)
print(choice == 2)
```

```output
True
True
True
True
```

### Test a candidate on examples

`znx.synth.verify_candidate` checks a bounded expression against input and expected-output pairs. Passing two cases establishes only those two results.

```znx
tested = znx.synth.verify_candidate("x*x", [[3,9], [4,16]])
print(tested.passed)
```

```output
2
```

### Check a symbolic result and an inconsistency

`std.sym.expand` multiplies out a polynomial. `std.sat.unsat_core` identifies conflicting clauses. The third clause is independent of the contradiction.

```znx
print(std.sym.expand("(x+1)^2"))
print(len(std.sat.unsat_core([[1], [-1], [2]])))
print(std.numtheory.gcd(36, 24))
print(std.complex.mul(std.complex.new(0, 1), std.complex.new(0, 1)).re)
```

```output
x^2 + 2*x + 1
2
12
-1.0
```

### Measure a transform and find a route

An inverse FFT should recover the original signal. Use a tolerance for floating-point readings. The graph example connects two stops and asks for their shortest path.

```znx
print(std.linalg.det([[2,0], [0,3]]))
wave = std.calculus.ifft(std.calculus.fft([1,2,3,4]))
print(abs(wave[2].re - 3) < 0.00001)
g = std.graph.new()
std.graph.add_edge(g, "a", "b")
print(join(std.graph.shortest_path(g, "a", "b"), " to "))
```

```output
6.0
True
a to b
```

### Read a message and combine four lanes

`std.bytes` converts UTF-8 text. The greater-than sign selects big-endian byte order in `std.struct`. A SIMD dot product multiplies paired elements and sums the products.

```znx
print(std.bytes.to_str(std.bytes.from_str("hello")))
packed = std.struct.pack(">HI", [256,42])
print(std.struct.unpack(">HI", packed)[0])
print(std.simd.dot(std.simd.i32x4([1,2,3,4]), [4,3,2,1]))
```

```output
hello
256
20
```

### Sort data and calculate a prediction

Select a row by sorted position. Read the tensor product by row and column. Each output row combines two inputs with weights 2 and 3.

```znx
df = std.df.from_rows([{"k":"b","n":2}, {"k":"a","n":4}])
print(std.df.rows(std.df.sort_by(df,"k"))[0].n)
print(std.tensor.matmul([[1,2],[2,3]], [[2],[3]])[1][0])
```

```output
4
13.0
```

## 25 • Operations checklist

| Task | Steps and expected evidence |
| --- | --- |
| Identify the toolchain | `zenox --version`, `znx --version` and both bootstrap stages print `Zenox 1.6.3`. |
| Start small | `zenox run -e "print(6 * 7)"` prints `42`. In `zenox start`, enter `print(42)`, then `.save demo.znx` and `.exit`. |
| Check limits | Without a project manifest, `zenox start` shows `Tokens: Unlimited and RAM: Unlimited`. Zenox Shell shows `Solo Mode: Unlimited`. Check parent folders and explicit environment limits before diagnosing a smaller budget. |
| Work on a project | Zenox Studio runs and debugs a file. Zenox Notebooks keeps cell state until restart. Zenox Playground runs offline Wasm with browser permissions. Zenox Docs searches and exports all six references. Zenox Package & Vault Manager manages local keys, signatures and packages. |
| Verify permissions | Create a disposable project with `zenox init demo` and enter it. Run `zenox vault keygen`, `zenox vault sign`, then `zenox vault verify`. The ML-DSA-65 signature covers policy. A UTF-8 BOM before the first section is accepted. Keep private keys out of packages. |
| Check an installation | `zenox doctor --offline --json` reports local checks. Run `zenox doctor` for release reachability. `zenox upgrade --check` checks availability and `zenox upgrade` applies a verified release. |
| Prepare evidence | `zenox audit-report --standard ai-safety --out audit.json` writes an evidence file. `zenox report demo.znx` prepares a report for review. Inspect it before sharing. |

### A local tool with an explicit boundary

Save the following tool in math.znx. In a second file, request the same MCP name as the client project's vault binding. Set `allow_mcp` to a list containing the binding `math = /absolute/path/to/zenox mcp serve math.znx` using your actual executable path. Re-sign a signed vault after editing. Use `--allow-unsigned-vault` only for a deliberately unsigned development project. The client skips startup notices before the first JSON object. Keep protocol messages on stdout and diagnostics on stderr.

```zenox
tool total(a: int, b: int) -> int:
    return a + b
```

```zenox
@require(mcp=["math"])
server = znx.mcp.connect("math")
print(server.call_tool("total", {"a": 8, "b": 5}))
```

```text
13
```

For a separate software attestation check, enable `allow_tee = true` in a test vault, sign it and run this file. `znx.tee.status` distinguishes the software provider from hardware-backed isolation. Never publish a sealing key or a private signing key.

```zenox
@require(tee=true)
print(znx.tee.status().hardware_backed)
```

```text
False
```

## 26 • Quick reference by task

Read a module row from left to right. For example, take `std.text` and `trim` to write `std.text.trim("  hello  ")`. Use the module name in Zenox Docs to find examples. A listed name grants no authority. Check the active vault and host support before calling an external service.

### Language building blocks

| Intent | Syntax and behavior |
| --- | --- |
| Bind and select | Use = to bind a value, commas to unpack, [head, ...tail] to capture a remainder, [i] for a subscript and .field for a record. Use type and isinstance to inspect values. |
| Transform | Arithmetic, comparisons, and/or/not, &&, double vertical bar and !, shifts and bitwise operators combine expressions. Dictionaries support union. Use fn(x) => x * 2 for a bounded callback, or a list or dictionary comprehension with for and if. |
| Branch and repeat | if, elif, else if and else choose a branch. match and case support guards and a wildcard. Use for, each, repeat or while with break and continue. @label names a loop. |
| Model values | enum defines constants or tagged alternatives. type names a type. interface lists requirements. schema validates fields on creation and assignment. Use def and return for functions, @requires and @ensures for contracts. |
| Handle failure | Use try, catch, finally and raise. A postfix ? propagates failure in a function. defer schedules cleanup in the current function or script. |
| Isolate effects | Use @require to narrow the manifest, with restrict to narrow a block, and with budget for local work limits. Top-level gain_access requires authorization in a signed project. |
| Keep evidence | trace records provenance for why. Create snapshots with cv_cong, restore with cv_load, and combine with cv_merge. Use cause and intervene for causal models. |
| Plan and coordinate | Use agent, prompt and tool for typed calls, goal with utility and reward for scoring, simulate for alternatives, swarm for multiple workers, and parallel for independent work. Use atomspace for facts and rules. |
| Organize | import loads dependencies. test and bench name repeatable checks. @platform limits code to a target. view, signal and computed express reactive state. |

### Built-ins and control helpers

`abs` · `all` · `allow` · `always` · `any` · `append` · `ask` · `atomic_int` · `bool` · `budget` · `cancel_token` · `channel` · `chr` · `computed` · `consensus` · `contains` · `count` · `cv_cong` · `cv_load` · `cv_merge` · `delete_item` · `deny` · `difference` · `endswith` · `enumerate` · `eventually` · `filter` · `find` · `float` · `guard` · `input` · `int` · `intersect` · `isinstance` · `join` · `keys` · `len` · `lower` · `map` · `max` · `mcp` · `merge` · `min` · `observation` · `open` · `ord` · `pad_left` · `pad_right` · `pop` · `pop_front` · `pow` · `print` · `push_front` · `range` · `read_file` · `recurse` · `recv` · `reduce` · `replace` · `reverse` · `round` · `score` · `send` · `set_item` · `shared_state` · `shell` · `signal` · `slice` · `sort` · `spawn_actor` · `split` · `sqrt` · `stage` · `startswith` · `str` · `strip` · `sum` · `sync` · `trim` · `type` · `type_of` · `union` · `unique` · `until` · `upper` · `values` · `weighted_vote` · `why` · `write_file` · `zip`

### Modules and members

| Namespace | Names |
| --- | --- |
| `std.audio` | mix · play · tone · wav |
| `std.bio` | align · dna · gc_content · rna · transcribe · translate |
| `std.bytes` | slice_view · from_str · new · read_u32_be · read_u32_le · to_str · write_u32_be · write_u32_le |
| `std.calculus` | curl · diff_num · div · fft · grad · ifft · integrate · laplacian · ode_rk4 · ricci_step |
| `std.canvas` | chart · line · new · png · rect · svg · text |
| `std.complex` | abs · add · arg · conj · div · exp · l_series · log · mul · new · pow · sub · zeta |
| `std.decimal` | add · div · mul · new · round · sub · to_str |
| `std.df` | agg · collect · csv · filter · from_rows · group_by · join · jsonl · lazy · parse_csv · parse_jsonl · read_csv · read_jsonl · rows · select · series · sort_by · write_csv · write_jsonl |
| `std.ecs` | query · set · spawn · world |
| `std.env` | get · has |
| `std.fixed` | add · div · mul · new · sub · to_float · to_str |
| `std.fs` | append · exists · glob · list_dir · read · read_text · write |
| `std.graph` | add_edge · betti_numbers · chromatic_bound · connected_components · euler_char · is_bipartite · new · shortest_path |
| `std.hdl` | and_gate · circuit · dff · or_gate · simulate_cycles · to_verilog · to_vhdl · xor_gate |
| `std.io` | print |
| `std.json` | parse · stringify |
| `std.linalg` | det · eigenvalues · expm · inv · norm · nullspace · rank · solve_linear · svd · trace |
| `std.math` | abs · bernoulli · ceil · checked_add · checked_mul · checked_sub · choice · cos · cosine · cosine_sim · dot · e · elliptic_add · elliptic_mul · elliptic_order_mod_p · exp · factorize · floor · gcd · is_prime · lcm · legendre_symbol · log · max · mean · min · mobius · mod_inv · mod_pow · next_prime · normalize · pi · pow · prime_pi · rand_float · rand_int · round · saturating_add · saturating_sub · shuffle · sin · sqrt · std_dev · tan · top_k · totient · von_mangoldt · wrapping_add |
| `std.net` | delete · get · json · post · put · serve · stream · tcp · udp |
| `std.neuro` | lif · lif_step · stdp |
| `std.numtheory` | bernoulli · elliptic_add · elliptic_mul · elliptic_order_mod_p · factorize · gcd · is_prime · lcm · legendre_symbol · mobius · mod_inv · mod_pow · next_prime · prime_pi · totient · von_mangoldt |
| `std.parquet` | decode · encode · read · write |
| `std.plan` | astar · htn · mcts |
| `std.prob` | infer · normal · observe · posterior · sample |
| `std.quantum` | circuit · cx · h · measure · statevector · to_qasm · x |
| `std.sat` | all_solutions · solve · unsat_core |
| `std.control` | pid_new · pid_step · low_pass · kalman_1d |
| `std.crdt` | g_counter · pn_counter · lww_map · or_set |
| `std.geo` | geohash_encode · bounding_box · point_in_polygon · haversine_km |
| `std.timeseries` | ewma · rolling_stats · zscore_anomalies · holt_forecast |
| `std.signal` | peak_detect · stft · fir_filter · rms |
| `std.stream` | lines · csv · jsonl |
| `std.parallel` | map_chunks · fused_reduce · stream |
| `std.crypto` | random_hex · base64url · unbase64url · hmac_sha256 · verify_hmac_sha256 |
| `znx.ledger` | open |
| `znx.pq` | keygen · seal · open |
| `znx.zk` | prove_range · verify_range · prove_membership · verify_membership |
| `std.simd` | batch_dot · batch_cosine · sum_axis · matmul_tiled · dot · f32x4 · f32x8 · i32x4 · max · min · sum |
| `std.spatial` | add · distance_3d · position · scene |
| `std.stats` | mean · median · monte_carlo · normal · std · stdev · uniform · variance |
| `std.struct` | pack · unpack |
| `std.sym` | diff · expand · factor · poly_gcd · resultant · simplify · solve · substitute |
| `std.sys` | args · exec · platform |
| `std.tensor` | batch_dot · batch_cosine · sum_axis · matmul_tiled · view · add · cosine · cosine_sim · cross_entropy · dot · gpu_matmul · matmul · mean · mse_loss · mul · normalize · ones · randn · relu · reshape · sigmoid · softmax · std_dev · top_k · train_step · transpose · zeros |
| `std.text` | chunk · endswith · find · hash_sha3 · join · lower · regex · replace · split · startswith · strip · template · trim · upper |
| `std.time` | monotonic_ns · elapsed_ms · format_date · iso_now · now_ms · sleep_ms · uptime_ms |
| `std.ui` | button · column · html · row · text |
| `std.units` | add · div · kg · meters · mul · seconds · sub · volts · watts |
| `znx.bridge` | dotnet · jvm · node · python |
| `znx.cluster` | map · submit |
| `znx.db` | open |
| `znx.edge` | load |
| `znx.eval` | assert_schema · benchmark · exact_match · score_faithfulness |
| `znx.ffi` | call |
| `znx.ground` | observation |
| `znx.mcp` | connect |
| `znx.memory` | cv_cong · cv_load · cv_merge |
| `znx.rag` | embed · index · rerank · search |
| `znx.sandbox` | spawn_vm |
| `znx.sim` | score |
| `znx.swarm` | weighted_vote |
| `znx.synth` | evolve · verify_candidate |
| `znx.tee` | attest · seal · status · unseal |
| `znx.wasm` | load |

### Permissions and commands

The vault sets bounds for net, fs, shell, env, MCP, TEE, bridges, FFI, GPU, RAM, disk, tokens and delegated gain_access. Use @require for an explicit subset. Validate the signature before relying on a project policy. Read and write only through approved paths. Inspect notebook data with the same care as script output.

Use zenox --help to see the current command syntax. Run code with run, start, repl and notebook. Open studio, docs, manager or playground. Manage a project with init, add, install, publish, vault, vendor and sbom. Inspect code with check, fmt, ast-query, test, bench, prove, fuzz, profile, doc, migrate, lsp and dap. Build and move projects with build, snapshot, pack-assets, import-py, import-code and import-c. Use mcp serve, audit-report, report, bug, telemetry, doctor and upgrade for operations.

## Why Use Zenox? (6 Reproducible Proofs)

Use the [current proof folder](https://github.com/ExnonArch/Zenox/tree/main/proofs/) including its signed `leakage.fing`. Start in the directory containing `proofs/`. In a Unix installation look under `share/zenox`. On Windows use the installation directory. Copy the folder into a new project to experiment without changing installed files.

```console
zenox --version
zenox run -e "print(6 * 7)"
zenox run proofs/run_all_proofs.znx
```

Expect `Zenox 1.6.3`, then `42`. The combined runner checks each answer and stops on a failed assertion. These are reproducible examples, not performance guarantees or independent security certification.

| Run a file under `proofs/` | What it checks | Expected line |
|---|---|---|
| [`01_zero_trust_sandbox.znx`](https://github.com/ExnonArch/Zenox/blob/main/proofs/01_zero_trust_sandbox.znx) | Four denied operations under narrowed permissions, checked without performing them | `PASS sandbox 4/4` |
| [`02_rust_speed_benchmark.znx`](https://github.com/ExnonArch/Zenox/blob/main/proofs/02_rust_speed_benchmark.znx) | Recursive fast doubling at 24 and a prime count through 1,000,000 | `PASS results 46368 78498` |
| [`03_exact_finance_decimal.znx`](https://github.com/ExnonArch/Zenox/blob/main/proofs/03_exact_finance_decimal.znx) | Exact decimal arithmetic and comparison | `PASS decimal 0.30` |
| [`04_auditable_ai_provenance.znx`](https://github.com/ExnonArch/Zenox/blob/main/proofs/04_auditable_ai_provenance.znx) | Tracing, temporal checks and answer grounding | `PASS provenance LTL grounding` |
| [`05_local_sqlite_rag_mcp.znx`](https://github.com/ExnonArch/Zenox/blob/main/proofs/05_local_sqlite_rag_mcp.znx) | A callable tool backed by an in-memory store and document search | `PASS Delivery takes two days.` |
| [`06_sandboxed_pyimport.znx`](https://github.com/ExnonArch/Zenox/blob/main/proofs/06_sandboxed_pyimport.znx) | Allow math and JSON, reject os and subprocess | `PASS math json native 10 denied 2` |

Proof 2 times the same odd-divisor trial loop through one million in Zenox and local Python 3. Both must count 78,498 primes. The printed milliseconds exclude Python startup and vary by machine. The tiny Fibonacci check may round to zero. Only run reviewed files in this signed folder. The benchmark permits Python timeit, which executes the fixed Python source supplied by the benchmark. Proof 6 requests only math and json. To expose proof 5 to a local MCP client, start `zenox mcp serve proofs/05_local_sqlite_rag_mcp.znx` and call `lookup` with `{"question":"delivery"}`.

## 27 • Working with missing data and typed states

Optional access `?.` tolerates a missing object or field. `??` evaluates its fallback only for `None`, keeping zero and false. A `guard` binding takes its exit on a false value and keeps the successful binding in scope. Finish the failure branch with a control transfer.

```znx
def wait_time(config):
    guard user = config else:
        return 30
    return user?.timeout ?? 10
print(wait_time(None), wait_time({"timeout":0}), False ?? True)
```

```output
30 0 False
```

Use an associated field to carry a value with a state. `if let` tests one case. When matching a known typed enum, cover each variant without guards or provide `case _:`. A guarded branch can fail and does not guarantee coverage.

```znx
enum JobState: Idle, Running(pct: int), Failed(reason: str)
job = JobState.Running(75)
if let JobState.Running(p) = job:
    print(p)
```

```output
75
```

Write the allowed errors after the return annotation. A declared caller propagating a fallible call with `?` must include its errors or handle them. Undeclared explicit raises fail preflight.

```znx
def positive(n: int) -> int throws ValueError:
    if n < 0:
        raise ValueError("negative")
    return n
def count(n: int) -> int throws ValueError:
    return positive(n)?
print(count(7))
```

```output
7
```

### Less boilerplate for data processing

Use `const` for a compile-time integer calculation or literal. `inline def` is a hint, with normal function semantics. Object destructuring binds named fields. A query expression filters then projects. Slices take a start, exclusive stop and nonzero step. Leave a bound blank to use the end in the direction of travel.

```znx
const SIZE = 2 + 3
inline def twice(n):
    return n * 2
{host, port} = {"host":"dev", "port":42}
xs = from x in [1,2,3] where x > 1 select twice(x)
print(host, port, SIZE, xs[0], "abc"[::-1])
```

```output
dev 42 5 4 cba
```

A generator can yield successive expressions or transform a range with a single loop. A consumer requests elements as it goes. A comprehension still stores its final list. Keep arbitrary nested generator control flow out of this release.

```znx
def values():
    for i in range(7):
        yield i * 2
print(sum([n for n in values() if n > 8]))
```

```output
22
```

For local SQL use a scoped database. The handle closes on exit including early exits. `query(db):` accepts a static SELECT with named parameters. The quote below stays inside a bound value. Do not interpolate SQL or use a parameter for a column name.

```znx
with znx.db.open(":memory:") as db:
    hub = "x' OR 1=1"
    rows = query(db): SELECT :hub AS value
    print(rows[0]["value"])
```

```output
x' OR 1=1
```

### Schema evolution and property changes

Indent a `get:` block beneath a computed field. A `didSet:` block sees `oldValue` and `newValue` on assignment. Migrations use `old` to read the source. Supply every stored destination field and omit computed fields.

```znx
schema Old: value: int
schema New:
    value: int
        didSet:
            print(oldValue, newValue)
    name: str
    double: int
        get:
            return self.value * 2
migrate Old -> New:
    value = old.value
    name = "ok"
v = std.schema.migrate(Old(7), New)
v.value = 8
print(v.double, v.name)
```

```output
7 8
16 ok
```

### Bounded tasks, channels and retries

Group independent `spawn` assignments together. They use a bounded parallel batch and synchronize before subsequent statements. `join()` reads a completed result. Use `select:` to check bounded channel readiness, with `case v = c.recv():` or `case c.send(value):`. Timeouts are milliseconds and never expand the enclosing budget. Browser execution has no native worker threads.

```znx
def work(i):
    return i + 1
h = spawn work(9)
c = channel(1)
c.send(h.join())
select:
    case v = c.recv():
        print(v)
    timeout 20:
        print(0)
```

```output
10
```

Use a stable operation key for `resilient`. Retries of a transient failure see changes made before failure. Choose `"exp"` or `"linear"` backoff. The native circuit breaker temporarily stops repeated failures. Completed keys are local to the session. A remote service must separately enforce deduplication across restarts.

```znx
n = 0
resilient(retries=2, backoff="linear", timeout_ms=1000, idempotency_key="invoice-1"):
    n = n + 1
    if n < 2:
        raise TimeoutError("retry")
print(n)
```

```output
2
```

## 28 • Check information flow, dimensions and replay

Mark confidential bindings with `secret` or `pii` after the colon. `@secret` and `@pii` can precede bindings. Static checks follow explicit assignments and reject sensitive output. Mark a carefully reviewed sanitizing function with `@redactor`. A decorator cannot establish that the author's transformation really anonymizes data. Keep untrusted code outside the trust boundary and use the vault to restrict effects independently.

```znx
@redactor
def mask(value: pii str) -> str:
    return "MASKED"
api: pii str = "sample"
print(mask(api))
```

```output
MASKED
```

Try `print(api)` instead to see the sensitive output diagnostic. Numeric unit tags disappear at runtime. Multiplication and division compose dimensions. Addition and comparison need matching tags. In particular, adding `std.decimal.new("50")<USD>` to `40<EUR>` fails with `UnitMismatchError`. Apply an explicit conversion with an approved rate first.

```znx
distance = 100.0<km>
duration = 2.0<h>
speed = distance / duration
print(int(speed))
```

```output
50
```

### Offline traces and development mode

In a writable project use a fresh filename. This example prints `9`. Keep recordings private. They contain state, timing and observed results. Do not record confidential inputs.

```text
record("session.znxrec"):
    x = 9
print(std.debug.replay("session.znxrec")[0].state.x)
```

`zenox run --record demo.znxrec demo.znx` records the program. `zenox replay demo.znxrec --step 1` reconstructs the first state from the recorded changes. Replay inspects data offline without repeating network calls. It does not reconstruct unobserved inputs. `zenox run --hot demo.znx` watches a running development session. Change a function body and save. The native process verifies the replacement and retains globals, schema values and open database handles. Use `on_reload()` at top level or print a direct function result to observe the change. Restart after changing setup or permissions. The reported verification time excludes file polling.

### Authenticated calls and offline mobile apps

For a loopback test, use a dedicated signed project allowing network access. Both peers need the authorized signing identity. Keep private keys out of application code. Run the server first. This example serves one authenticated call. Signing authenticates the exchange without providing transport confidentiality.

```text
@require(net=True)
@distributed
def twice(x: int) -> int:
    return 2 * x
znx.mesh.serve(8765)
```

```text
@require(net=True)
print(znx.mesh.call("127.0.0.1:8765", "twice", [21]))
```

The client prints `42`. A missing network declaration or unsigned identity must fail. For a browser-only project use `zenox build --target pwa demo.znx -o site`. Serve the directory over HTTPS or localhost. Open the page, wait for the service worker to install and reload before testing offline. The exported program uses the bundled Wasm engine. A browser cannot open native sockets, load a vault signing key or execute host commands.

### Community packages

`zenox pkg install json_schema` resolves the bundled starter offline. The other starters are `csv_kit` for individual CSV records and `http_mock` for deterministic response objects. The mock makes no network requests. For external signed archives specify a trusted publisher and a registry directory or URL. Review the digest and capability bounds before installation. An import cannot grant permissions.

```znx
import json_schema
from csv_kit import header
import http_mock
print(json_schema.required({"id":3},["id"]), header("a,b")[1], http_mock.ok("yes").status)
```

```output
True b 200
```

## 29 • Zenox 1.6.3 at work

Start in an empty directory. Save one example at a time as `main.znx` and run `zenox check main.znx` followed by `zenox run main.znx`. Each output below shows the program text inside the terminal dividers. Applications that handle real approvals need a signed project. Use the installed command line for those exercises.

### Protect a customer record

Mark a field `sensitive` or `@sensitive` to hide its value when a record or a container of records reaches `print`, `str`, f-string formatting or `std.json.stringify`. Zenox conservatively masks the same field name in other objects during the session. The field remains readable by program logic. A developer who prints an extracted scalar can still disclose it. Use the information-flow qualifiers in section 28 when values must stay out of a sink.

```znx
schema Customer: name: str, sensitive card_token: str
customer = Customer("Jo", "unused-demo-value")
print(std.json.stringify(customer))
print(customer.name, customer.card_token == "unused-demo-value")
```

```output
{"card_token":"[REDACTED]","name":"Jo"}
Jo True
```

### Enforce the order of operations

Start with one named initial state. Every transition lists its source and destination. An unlisted jump raises `InvalidTransitionError`. The checker can reject a literal jump in a straight-line sequence. Dynamic targets still pass through the same test when the program runs.

```znx
machine OrderFlow:
    states: [Pending, Paid, Shipped]
    initial: Pending
    transition Pending -> Paid:
    transition Paid -> Shipped:
order = OrderFlow()
order.transition("Paid")
print(order.state)
```

```output
Paid
```

### Make decisions traceable

A policy evaluates its rules in order, returns the first match and denies by default. Within a `trace:` block, `why(decision)` includes the policy name, result and source line, such as `ExportCompliance.review@3`. Rules can depend on fields of `ctx`.

```znx
policy ExportCompliance:
    deny when ctx.blocked:
    review when ctx.amount > 10:
    allow when True:
decision=ExportCompliance({"blocked":False,"amount":11})
print(decision)
```

```output
review
```

### Bound scheduled work and failure recovery

`on event` handlers run in declaration order when the program emits a payload. A schedule uses a finite count and millisecond deadlines. This is cooperative scheduling. A handler completes before its next invocation, and the enclosing budget still applies.

```znx
on event("topic"):
    print(payload)
schedule every(1, count=2):
    emit("topic", 42)
```

```output
42
42
```

A `supervisor` restarts failed calls in order with bounded backoff. Separate calls directly inside the native block are independent workers. A block that also contains assignments forms one retry unit. The example deliberately fails on the first attempt. Inspect `worker_crash` events through the recorder. Permission denials, cancellation and exhausted budgets are terminal. Use transaction IDs when a worker performs external effects.

```znx
attempts=0
supervisor(strategy="one_for_one", max_restarts=2, backoff_ms=1):
    attempts=attempts+1
    guard(attempts>1,"retry")
print(attempts)
```

```output
2
```

### Scope scratch storage

An `arena:` bounds the lifetime of temporary bindings. The native evaluator stores temporary collection slots together in a byte buffer with offsets and drops the buffer as one region. Encoding, reading and scope restoration still have costs. Keep a result outside the block by changing the program design, since references to its local values cannot escape.

```znx
arena:
    xs=[1,2,3]
    print(sum(xs))
```

```output
6
```

### Stream one record at a time

The next exercise writes a local file named `rows.jsonl`. Use an empty scratch directory with read and write access. The invalid third record is deliberately left unread. `std.stream.lines` returns strings, `std.stream.csv` yields records keyed by the header and `std.stream.jsonl` parses one JSON value per line. Place `take` before `collect` for large inputs. Use `fold` to keep a running result. Parsing and the returned values consume memory even though the reader reuses its input buffer.

```text
@require(fs="read_write")
std.fs.write("rows.jsonl", "{\"v\":1}\n{\"v\":3}\ninvalid")
print(std.stream.jsonl("rows.jsonl").filter(fn(r) => r.v > 1).map(fn(r) => r.v).take(1).fold(0, fn(a,b) => a+b))
```

```output
3
```

### Simulate equipment safely

Place `allow_edge = ["sim://line"]` under `[vault]` in a disposable project. Sign it with `zenox vault keygen` and `zenox vault sign`. The simulator responds locally with consecutive register values starting at the requested address. It performs no physical action.

```text
@require(edge=["sim://line"])
print(znx.edge.mqtt_publish("sim://line", "speed", 8), len(znx.edge.modbus_read("sim://line", 0, 3)))
```

```output
True 3
```

The installed runtime additionally supports explicit numeric-IP `mqtt://` and `modbus://` endpoints with ports. A live endpoint needs a signed vault plus both network and edge permissions in the program and vault. MQTT uses a QoS 1 publish and checks the acknowledgement. Modbus reads 1–125 holding registers. These transports are plaintext. Use the simulator for learning and keep real deployments on an isolated, trusted link. The Playground only accepts allowed simulators.

### Review a signed agreement

`zenox explain trade.znx` checks the source and summarizes permissions, external calls, declared protections, clauses, states and approvals without executing settlement. This example uses integer cents. The settlement runs only after both signers have approved the program and the same ordered arguments.

```text
book = znx.ledger.open(":memory:")
@quorum(required=2, signers=["ops", "finance"])
contract Release:
    clause "Release on clearance"
    require ctx.ready
    book.post("T1", [{"account":"bank","debit":ctx.amount}, {"account":"sales","credit":ctx.amount}])
    return book.balance("bank")
print(Release({"ready":True,"amount":25}))
```

Each signer generates a distinct ML-DSA-65 key pair in their own directory. The project owner sets `quorum_keys` to an array of `name=pqc_pk:BASE64` strings in the signed vault. Encode the public key file bytes as standard Base64. Keep private keys outside the project and distribute only detached approval files. Each reviewer inspects the exact source before signing. For example, in a POSIX shell the operations reviewer runs

```sh
zenox explain trade.znx
zenox approve trade.znx --function Release --args '[{"ready":true,"amount":25}]' --signer ops --key /secure/ops/vault_owner.sk
```

Finance uses its own name and key. Combine the resulting files under `.zenox/approvals/` and run the program. Missing or invalid signatures produce `SecurityViolation`. Reusing approvals for an unchanged request is possible. Include a unique operation ID and enforce uniqueness in the ledger for one-time operations. Terms require human review. Zenox checks the programmed conditions and signatures only.

```output
25
```

### Wait for a person

Inside a workflow or agent, `await approval` looks for an authenticated decision. The example runs with no trusted signers or test variable, so it returns false. The installed runtime polls for the detached approval within its deadline. Use `zenox approve main.znx --function @approval --args '["Proceed?"]' --signer owner --key /secure/owner/vault_owner.sk` for a configured owner. The optional CI switch accepts exactly `ZENOX_AUTO_APPROVE=1` when the environment policy permits reading it. Omit the switch in production. The browser cannot grant an authenticated approval.

```text
workflow confirm():
    approved = await approval("Proceed?", approver="owner", auto_test_env="ZENOX_AUTO_APPROVE")
    return approved
print(confirm())
```

```output
False
```

## 30 • Replication, proofs and encrypted records

### Merge disconnected work

Give each independent writer a unique ID. A G-counter only increases. A PN-counter adds `decrement`. A last-writer-wins map uses `put`, `get` and `delete` with logical time and writer ID as the tie-breaker. An observed-remove set uses `add`, `remove` and `contains`. Unseen concurrent additions survive a removal. Repeating a merge leaves the value unchanged.

```znx
a=std.crdt.g_counter("A")
b=std.crdt.g_counter("B")
a.increment(2)
b.increment(3)
a.merge(b)
a.merge(b)
print(a.value())
```

```output
5
```

Use `std.crdt.pn_counter`, `std.crdt.lww_map` or `std.crdt.or_set` for the other three types. Save `replica.to_json()` or `replica.to_bytes()` and restore with `std.crdt.restore(saved, "new-writer")`. Distribute state only through authenticated channels. Remove tombstones only when all replicas have observed them.

### Verify before execution

`prove` checks linear arithmetic with integer coefficients over rational variables, using exact elimination. The assumptions and the negated assertion must have no shared solution. The checker rejects nonlinear terms and formulas beyond its work limits. Change the conclusion to `balance - amount > 0` to see a concrete counterexample where the two amounts are equal.

```znx
prove(amount > 0 and balance >= amount):
    assert balance - amount >= 0
print("verified")
```

```output
verified
```

### Demonstrate a private claim

Range proofs check two linked nonnegative differences with 64-bit Bulletproofs and fresh randomness. Both endpoints are inclusive. The salt provides context for the random blinding and does not authenticate the prover. A successful check alone does not associate the hidden value with an external record.

Membership uses a public list of commitments, its SHA3-256 root and a proof of knowledge of one opening. Pin the list independently. Low-entropy names in this toy example are guessable. Use random high-entropy credentials for a real evaluation. Creating a list does not authorize it. These protocols and the envelope below have no independent Zenox security certification.

```text
p=znx.zk.prove_range(23,18,65,"employee")
print(znx.zk.verify_range(p,18,65), znx.zk.verify_range(p,19,65))
root=znx.zk.commitments(["amy","pat","joy"])
m=znx.zk.prove_membership("pat",root)
print(znx.zk.verify_membership(m,root))
```

```output
True False
True
```

### Seal a record

The local envelope combines ML-KEM-768 and X25519 with HKDF-SHA256 and ChaCha20-Poly1305. Authenticate the recipient public key separately. An incorrect recipient or altered envelope fails to open. Keep the secret key out of logs and backups unless they are separately protected. Avoid print statements for any secret scalar.

```text
pair=znx.pq.keygen()
envelope=znx.pq.seal("hello",pair.pk)
print(znx.pq.open(envelope,pair.sk))
```

```output
hello
```

### Balance an append-only journal

The journal accepts positive integer debits and credits in one minor unit per book. Postings must balance and transaction IDs must be unique. An account balance is debits minus credits. The installed runtime can reopen a project-relative `.ledger` or `.db` file with filesystem permission. The browser supports memory journals. A hash chain detects inconsistent entries. Detecting full database replacement or rollback requires independently anchoring the tip.

```znx
l=znx.ledger.open(":memory:")
l.post("TX",[{"account":"bank","debit":25},{"account":"sales","credit":25}])
print(l.balance("bank"),l.balance("sales"),l.verify_chain())
```

```output
25 -25 True
```

## 31 • Measurements and local signal analysis

### Control a bounded actuator model

`pid_step` updates the controller history. Supply the elapsed time in seconds and choose limits suitable for the model. `kalman_1d` returns estimate, error and gain. `low_pass` uses a weight between zero and one. The sample truncates three results for display. This software does not promise hard real-time deadlines or device safety certification.

```znx
pid=std.control.pid_new(2,0,0,-4,4)
print(int(std.control.pid_step(pid,10,2,1)),int(std.control.low_pass(4,10,0.5)),int(std.control.kalman_1d(0,1,10,1,0).estimate))
```

```output
4 7 5
```

### Check distances and geofences

Latitude and longitude are degrees. Vertices are latitude-longitude pairs. The spherical distance is in kilometres. A bounding box can cross the international date line, in which case west exceeds east. Geohash precision ranges from 1 to 12 characters.

```znx
print(int(std.geo.haversine_km(0,0,0,1)), std.geo.point_in_polygon(1,1,[[0,0],[0,3],[3,0]]))
print(std.geo.geohash_encode(42.6,-5.6,5),std.geo.bounding_box(0,0,1).north>0)
```

```output
111 True
ezs42 True
```

### Look for unusual measurements

EWMA smooths a series. Z-score detection reports zero-based indices using the population deviation. Holt forecasting projects a level and trend. Rolling windows yield mean, variance and standard deviation for each complete window.

```znx
print(int(std.timeseries.ewma([0,10],0.5)[1]),std.timeseries.zscore_anomalies([0,0,0,9],1.5)[0])
print(int(std.timeseries.holt_forecast([1,2,3],0.5,0.5,1)[0]),int(std.timeseries.rolling_stats([1,2,3],2)[0].mean))
```

```output
5 3
4 1
```

### Inspect a waveform

RMS measures signal energy in amplitude units. Peak detection checks local maxima against a minimum height. FIR output uses causal coefficients. STFT returns one-sided arrays of real and imaginary pairs for each complete periodic Hann window. The final output counts frames.

```znx
print(int(std.signal.rms([3,-3])), std.signal.peak_detect([0,4,1],3)[0])
print(int(std.signal.fir_filter([2,3],[1,1])[1]), len(std.signal.stft([0,1,0,-1,0,1],4,2)))
```

```output
3 1
5 2
```

## 32 • Migration fields, optional values and SQLite in Zenox 1.6.3

When you add a column or change a record shape, each right-hand side in `migrate` reads from the original record. Use a short field name or `self.field`. Earlier programs using `old.field` still work. The left side names the destination. Define each destination field exactly once. These names stay local to the migration.

```znx
schema Original: id: int, weight_kg: int
schema Copy: id: int, weight_kg: int
migrate Original -> Copy:
    id = id
    weight_kg = self.weight_kg
schema Latest: id: int, weight_kg: int
migrate Copy -> Latest:
    id = self.id
    weight_kg = weight_kg
first = Original(7, 12)
second = std.schema.migrate(first, Copy)
last = std.schema.migrate(second, Latest)
print(last.id, last.weight_kg)
```

```output
7 12
```

A question mark after a type accepts either a value of that type or `None`. Use `??` to supply a fallback. Passing a number to `check_user` still fails. A question mark after a call, as in `fetch()?`, propagates an error instead.

```znx
def check_user(name: str?) -> str:
    return name ?? "guest"
x: int? = None
print(check_user(None), check_user("Lee"), x == None)
```

```output
guest Lee True
```

The same spelling works on a record field and a function result. Both construction and subsequent assignments check the field.

```znx
schema Contact: name: str?
def nickname(c: Contact) -> str?:
    return c.name
c = Contact(None)
print(nickname(c) ?? "guest")
c.name = "Sam"
print(nickname(c))
```

```output
guest
Sam
```

Assign the result of a `match` to a variable. Zenox evaluates the subject once and computes the value of the first matching arm whose guard succeeds. Include an unguarded arm for every variant of a known enum or finish with `case _`. For an uncovered dynamic input, the expression raises `MatchError`. Existing statement blocks still run statements.

```znx
enum BatchState: Done(n: int), Idle
st = BatchState.Done(8)
status_msg = match (st):
    case BatchState.Done(n) if n > 5: f"done:{n}"
    case BatchState.Done(n): "small"
    case BatchState.Idle: "waiting"
print(status_msg)
```

```output
done:8
```

A short case can stay on one line. You can also indent one value under a case or return a match from a function.

```znx
x = match 3: case _: "ok"
def label(n):
    return match n:
        case 3:
            "three"
        case _: "other"
print(x, label(3), label(7))
```

```output
ok three other
```

Use `db.exec` and `db.execute` interchangeably. The module forms take the open handle first. Keep values in the parameter list and use `query` for rows. These aliases observe the same vault and transaction checks. This example uses a fresh in-memory database.

```znx
db = znx.db.open(":memory:")
db.exec("CREATE TABLE jobs(n INTEGER)")
db.execute("INSERT INTO jobs VALUES (?)", [1])
znx.db.exec(db, "INSERT INTO jobs VALUES (?)", [2])
znx.db.execute(db, "INSERT INTO jobs VALUES (3)")
print(db.query("SELECT sum(n) AS total FROM jobs")[0]["total"])
```

```output
6
```

### Check a session budget

Start `zenox start` in an empty folder, enter `a=9`, then enter `.budget`. The resource line reads

```output
Tokens: Unlimited | RAM: Unlimited
```

Zenox Shell displays `DESKTOP / 1.6.3` and starts with Solo limits off. The kernel confirms the active policy before the Shell reports `Solo Mode: Unlimited`. An inherited vault can restrict files and networking while leaving both resource limits unlimited. An explicit token or RAM cap still applies independently. Use `.exit` to leave the terminal session.

## 33 • Transitions, policy results and exact payments in 1.6.3

### Run a hook on a legal transition

A bare edge changes the state. Indent `pass` to leave a visible placeholder, or write a hook using ordinary statements. The hook runs once after validation and before the state changes. In the hook, `self.state` is the source state. If the hook raises, the transition does not commit. Hooks use the caller’s active permissions and budgets.

```znx
machine Dispatch:
    states: [New, Ready, Paid, Closed]
    initial: New
    transition New -> Ready:
    transition Ready -> Paid:
        pass
    transition Paid -> Closed:
        print("closed")
order = Dispatch()
order.transition("Ready")
order.transition("Paid")
order.transition("Closed")
print(order.state)
```

```output
closed
Closed
```

### Return a custom policy decision

Zenox tests rules in order. An empty rule returns its keyword. An indented `return` supplies a value only for the first matching rule. `why(decision)` still identifies that rule. When no rule matches, the outcome is `deny`.

```znx
policy Review:
    deny when ctx.blocked:
    allow when ctx.usd <= 10000:
        return "approved"
    review when True:
        return ctx.label
print(Review({"blocked": True}), Review({"blocked": False, "usd": 5}), Review({"blocked": False, "usd": 11000, "label": "manual"}))
```

```output
deny approved manual
```

### Add a single item to a list

For a named list, `items.append(x)`, `push(items, x)` and `append(items, x)` update the binding. All three retain cycle and memory checks. Adding `[x]` with `+` creates a separate list.

```znx
items = [1]
items.append(2)
push(items, 3)
append(items, 4)
print(sum(items + [5]), len(items))
```

```output
15 4
```

### Use either spelling for a key

`pk` and `public_key` select the same public key. `sk` and `secret_key` select the same private key. Keep the private key out of output and logs. This example compares aliases and opens one envelope without displaying key material.

```znx
kp = znx.pq.keygen()
print(kp["pk"] == kp["public_key"], kp["sk"] == kp["secret_key"])
box = znx.pq.seal("hello", kp["public_key"])
print(znx.pq.open(box, kp["secret_key"]))
```

```output
True True
hello
```

### Keep a scalar result from an arena

Initialize each result before the block. After a successful exit, assignments to those names can carry out integers, floats, booleans and strings. Temporary lists and dictionaries stay in the arena. Reduce a collection to a scalar before leaving.

```znx
total = 0
label = ""
ok = False
ratio = 0.0
arena:
    scratch = [1, 2]
    scratch.append(3)
    total = sum(scratch)
    label = "done"
    ok = total == 6
    ratio = total / 4
print(total, label, ok, ratio)
```

```output
6 done True 1.5
```

### Record an exact payment

`post` takes nonnegative integer minor units. For a currency with 100 minor units per major unit, `post_decimal` converts a decimal or quoted decimal string into minor units before balancing the entry. Binary floats, negative amounts, overflow and fractions of a cent are rejected. Balances stay in minor units. Here the bank receives 150,000 cents and pays a fee of five cents.

```znx
book = znx.ledger.open(":memory:")
amt = std.decimal.new("1500.00")
book.post_decimal("order", [{"account": "bank", "debit": amt}, {"account": "sales", "credit": "1500.00"}])
book.post("fee", [{"account": "sales", "debit": 5}, {"account": "bank", "credit": 5}])
print(book.balance("bank"), book.balance("sales"), book.verify_chain())
```

```output
149995 -149995 True
```

## Zenox 1.6.3 packages and compiler tools

Use 24 signed Zenox libraries offline. Each ships as a readable `lib.znx` with an ML-DSA-65 signature and a SHA3-256 digest in `zenox-pkg.toml`. Updating a library does not require a compiler rebuild.

| Import | Start here |
| --- | --- |
| `geo` | Encode coordinates with `geohash_encode` and measure distance with `haversine_km`. |
| `timeseries` | Smooth measurements with `ewma` and flag unusual values with `zscore_anomalies`. |
| `signal` | Use `rms`, `peak_detect` and `stft` to examine samples. |
| `control` | Pass the state from `pid_new` to `pid_step`. Keep its returned PID state for the next sample. |
| `crdt` | Merge replicas with distinct node names. Keep the value returned by each update. |
| `ledger` | Post signed integer amounts that sum to zero. Retain the returned journal and call `verify_chain`. |
| `json_schema` | Check required keys with `required`. |
| `csv_kit` | Read simple delimited records with `header` and `row`. |
| `http_mock` | Create offline responses with `ok` and `missing`. |
| `audit_report` | Render escaped Markdown and HTML with finding codes, paths and line numbers. |
| `env_guard` | Flag likely credential literals and sensitive output locally. |
| `invoice_kit` | Check identifiers and compute exact USD and EUR amounts in cents. |
| `cli_table` | Align, sanitize and clip fields for fixed-width terminal output. |

Start in a new directory. Save this as `example.znx` and run `zenox run example.znx`.

```zenox
import geo as g
from http_mock import ok, missing
print(int(g.haversine_km(0,0,0,0)), ok("ok").status, missing().status)
```

```output
0 200 404
```

### Choose the publisher

ExnonArch/Zenox is the official read-only distribution and core release repository. Only the owner publishes changes to ExnonArch/Zenox/packages/. Report bugs through Issues. For community libraries, open a pull request in ExnonArch/zenox-packages/libraries/ with a separate directory for each library.

Run `zenox pkg install zenox:geo` for the official library from ExnonArch/Zenox. Use `zenox pkg install community:name` for a reviewed submission in ExnonArch/zenox-packages. Replace `name` with a published package. A bare name checks a local signed project package first, then the official collection, then the community repository. For a separate Git repository, run `zenox pkg install https://github.com/owner/project.git@v1.0.0` with the actual owner, project and tag. A `git:` prefix is also accepted. Use a full commit ID for reproducible installs. Private repositories require Git credentials.

Inspect `zenox pkg list` and `zenox pkg info geo`. Review and commit `zenox.lock`, which records the source, version, SHA3-256 digest and publisher fingerprint. Verify a new community or Git publisher independently before first use. To fetch changes, run `zenox pkg update geo` or `zenox pkg update`. Each name has one cache location under `~/.zenox/packages/`. Import checks the lock and any project dependency pin before executing. Conflicting pins fail closed. Imports do not fetch remote code. Package signatures grant no extra access to files, networks, shell commands, Python or MCP.

### Publish a library

1. Run `zenox pkg init greetings`. Edit `greetings/lib.znx` and set the version and description in `greetings/zenox-pkg.toml`.
2. Create a dedicated publisher key with `zenox vault keygen` in a private directory outside your repository. Keep the secret key offline between releases.
3. Run `zenox pkg publish greetings --key /private/path/vault_owner.sk`. This signs the manifest locally. Review the files and test with `zenox test greetings`. Repeat signing after any module edit.
4. Share the signed package at your Git repository root or submit it under `libraries/greetings/` in [ExnonArch/zenox-packages](https://github.com/ExnonArch/zenox-packages). Include a license, examples and tests. Only core maintainers publish official packages.

### Use Python alongside Zenox

Install Python on the host. In a separate project, grant `allow_py = ["math", "json"]` and `allow_fs = "read_only"` under `[vault]`, then sign the project vault. Declare the same access in your program. The example in `examples/dual_interop.znx` uses both runtimes.

```zenox
@require(fs="read_only", py_allow=["math","json"])
import http_mock as mock
pyimport math as py_math
pyimport json as py_json
data = py_json.loads('{"length": 81}')
print(mock.ok(py_math.sqrt(data.length)).status)
print(int(py_math.sqrt(data.length)))
```

```output
200
9
```

Use `znx.py.import_lib("math")` for a module handle. Pass strings, booleans, finite numbers, lists and dictionaries with string keys. A Python worker has the host user's privileges. Only grant modules you trust. The Playground cannot launch Python. A signature authenticates a grant without making third-party code safe.

### Inspect a function and measure its cost

```zenox
/// Double a positive integer.
def twice(x: int) -> int:
    requires x > 0
    ensures result == x * 2
    return x * 2

#check twice
#eval 2 + 3
print([1, 2].len(), "ok".upper(), twice(3))
test "double two":
    assert twice(2) == 4
bench "double":
    twice(2)
```

`zenox run` prints `2 OK 6`. Run `zenox check` to see the function signature and the constant result `5`. Use pure constant expressions in `#eval`. Run `zenox test` for isolated tests and `zenox bench` for median milliseconds per operation. Supply the source path to each command. `zenox doc example.znx --format html` extracts triple-slash comments, signatures and contracts. Use `md` for Markdown.

Write `schema Point deriving(Eq, Repr, Hash): x: int` or put `@deriving(Eq, Repr, Hash)` above a schema or enum for structural comparison, readable formatting and deterministic hashing. A direct method takes precedence over calling a free function with the receiver as its first argument. Keep array reads inside a simple `for i in range(0, len(arr)):` loop when the array stays unchanged. The evaluator can reuse buffers for owned updates and avoid redundant indexing in eligible loops.

For tooling, use `zenox ast example.znx --json`, `zenox check example.znx --json` or `--error-format=json` with check, run and build. `zenox build example.znx --target native --release -o app` omits test and benchmark code and strips development contracts. Always enforce security decisions through the vault and normal program logic.

## Mobile & Termux (Android ARM64)

On an ARM64 device run `uname -m` and look for `aarch64` or `arm64`. Download `zenox-termux-arm64.tar.gz` and the signed checksum files from the matching release. Verify provenance and the SHA3-256 digest before extracting. From a writable directory in your home folder run the following commands.

```sh
tar -xzf zenox-termux-arm64.tar.gz
sh install.sh
zenox --version
cd "$PREFIX/share/zenox"
zenox run proofs/01_zero_trust_sandbox.znx
```

The installer recognizes Termux from its prefix or Android platform and installs both command-line binaries under `$PREFIX/bin`. On ARM64 Linux use `~/.local/bin` on PATH and `~/.local/share/zenox` for the examples. Both layouts include the compiler, handbook, proofs and packages without desktop launchers. The same archive is selected by `get_zenox.sh`. Testing under an emulated Linux kernel does not establish compatibility with every Android device or OS policy.

## Formal Verification, Proven `Vec` & Zero-Bounds-Check Safety

Check a shelf lookup before it reaches production. The verifier checks vector length and proves the range of `i` using integer constraints. An out-of-range constant or an unproven index produces `ProofFailureError`. The closed range-loop optimizer consumes successive values by iterator. General access and updates retain Rust safety checks.

~~~znx
port: int where port>=1 and port<=65535 = 8080
ghost count = 4
static_assert count > 0
stock: Vec[int, 4] = [3,4,5,6]
total = 0
for i in range(0,stock.len()):
    invariant i>=0
    total = total+stock.at(i)
print(total,port)
~~~

~~~output
18 8080
~~~

Use `Vec.new()` or `Vec.with_capacity(8)` for a growable vector. Capacity starts with zero initialized elements. Call `v.push(42)`, `v.set(0,7)`, then `v.pop()` to retrieve 7. A fixed-length vector cannot grow. Keep changes to length outside conditional paths. Write loop invariants at the start of a straight-line loop body. The solver checks entry and preservation. Its supported fragment includes affine inequalities and simple nonnegative squares. Use a lemma to state a relationship once.

~~~znx
lemma grows(n: int):
    proof:
        assert n+1>n
prove:
    assert grows(9)
print("checked")
~~~

~~~output
checked
~~~

`static_assert` and ghost bindings are erased after checking. Ordinary `assert` runs in the program. Use `zenox check --allow-holes demo.znx` for a draft with a standalone `hole()`. A development `admit("draft")` produces a warning. Release builds reject it unless explicitly invoked with `--allow-admit`. Keep admissions out of published proofs. Use `zenox info demo.znx:7:5` or editor hover to inspect the available bindings and goals. Successful checks store SHA3-256 fingerprints under `.zenox/verify_cache.json`. The file is advisory. Changing a local cache cannot grant capabilities.

Read immutable windows with `std.tensor.view(t, start, count)` and `std.bytes.slice_view(packet, start, count)`. In a native session, stream workers start at enqueue and results come back in submission order at sync. Use `std.time.monotonic_ns()` for short local measurements. Compare repeated runs on the same hardware. See [the additional lessons](https://github.com/ExnonArch/Zenox/tree/main/learning/08_real_world_patterns).

### What changed in 1.6.3

On native targets, `Vec.with_capacity(n)` reserves space for n elements and starts with length zero. The reservation counts against the RAM budget. Browser arrays grow on demand. Range loops can use typed arithmetic for ordered numeric branches and indexed reads. Keep runtime checks wherever the verifier cannot establish safety.

The checker follows both paths of nested affine `if` and `else` statements in loop invariants. All three compiler stages record successful checks. The cache stores row numbers for previous contradictions. A later check rechecks those rows against the current expressions and falls back to the complete proof if necessary. It never accepts a stored verdict. `reused_cores` counts smaller proofs verified on this pass.

A generator can filter each item before yielding it. This example only doubles values that pass the test.

~~~znx
def matches(n: int):
    for i in range(n):
        if i % 2 == 0:
            yield i * 2
print([x for x in matches(6)])
~~~

~~~output
[0, 4, 8]
~~~

The native Python worker checks module permissions on each call and restricts file and process activity through Python audit events. Only allow trusted modules. Native extensions still require host isolation. The signed `toml_lite` package now handles digit separators, base prefixes, multiline quotes and continued lines.

## Docker & GitHub Codespaces Quickstart

Open the distribution repository in a dev container or build on Linux amd64 or arm64. For private downloads set `GH_TOKEN` to a read-only token with access to the distribution and pass it as a BuildKit secret. Never place credentials in a Dockerfile or a build argument. The build verifies release files against the SHA3-256 manifest in the checkout. An installer or archive for another architecture cannot substitute for the selected target.

~~~sh
docker build --secret id=github_token,env=GH_TOKEN -t zenox:1.6.3 .
docker run --rm zenox:1.6.3 zenox --version
docker run --rm zenox:1.6.3 zenox run learning/08_real_world_patterns/30_proven_inventory.znx
~~~

The image includes the compiled CLI, VSIX, 24 official packages, proofs, flagships, software and 362 lessons. Python interoperability requires a separate trusted Python installation. The dev container uses a non-root account. Use a writable workspace for your own projects.
