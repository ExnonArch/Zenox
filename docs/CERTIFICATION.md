# Zenox enterprise evidence and certification reference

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

## 7. Verify the 0.7.0 packages

Record the package checksum, guest or host OS, architecture, command, output and exit status together. Look for the exact banner Zenox 0.7.0. Check a hello program, the signed project vault, the compiler fixed point and the six launchers separately. Reinstall over the same prefix, count registrations and uninstall with a disposable home containing sentinel user files.

The Windows release host has no running WSL distribution or Docker engine. Its local Linux test uses a Debian x86-64 guest with a real Linux kernel under QEMU software emulation. This exercises the Debian package and the tar installer, including the GUI smoke tests under Xvfb. Timing measurements under emulation do not predict native performance.

The macOS job uses a separate Apple Silicon Mac. Record whether an Intel slice ran through translation or was only inspected. A universal binary header alone says nothing about runtime behavior. A successful local installation does not establish Apple notarization or external certification.

## 24 • Verified field exercises for Zenox 0.7.0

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
| Identify the toolchain | `zenox --version`, `znx --version` and both bootstrap stages print `Zenox 0.7.0`. |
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
| `std.bytes` | from_str · new · read_u32_be · read_u32_le · to_str · write_u32_be · write_u32_le |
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
| `std.simd` | dot · f32x4 · f32x8 · i32x4 · max · min · sum |
| `std.spatial` | add · distance_3d · position · scene |
| `std.stats` | mean · median · monte_carlo · normal · std · stdev · uniform · variance |
| `std.struct` | pack · unpack |
| `std.sym` | diff · expand · factor · poly_gcd · resultant · simplify · solve · substitute |
| `std.sys` | args · exec · platform |
| `std.tensor` | add · cosine · cosine_sim · cross_entropy · dot · gpu_matmul · matmul · mean · mse_loss · mul · normalize · ones · randn · relu · reshape · sigmoid · softmax · std_dev · top_k · train_step · transpose · zeros |
| `std.text` | chunk · endswith · find · hash_sha3 · join · lower · regex · replace · split · startswith · strip · template · trim · upper |
| `std.time` | elapsed_ms · format_date · iso_now · now_ms · sleep_ms · uptime_ms |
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

## Why Use Zenox? (5 Reproducible Proofs)

Start in the directory containing `proofs/`. In a Unix installation look under `share/zenox`. On Windows use the installation directory. Copy the folder into a new project to experiment without changing installed files.

```console
zenox --version
zenox run -e "print(6 * 7)"
zenox run proofs/run_all_proofs.znx
```

Expect `Zenox 0.7.0`, then `42`. The combined runner checks each answer and stops on a failed assertion. These are reproducible examples, not performance guarantees or independent security certification.

| Run a file under `proofs/` | What it checks | Expected line |
|---|---|---|
| `01_zero_trust_sandbox.znx` | Four denied operations under narrowed permissions, checked without performing them | `PASS sandbox 4/4` |
| `02_rust_speed_benchmark.znx` | Recursive fast doubling at 24 and a prime count below 10,000 | `PASS results 46368 1229` |
| `03_exact_finance_decimal.znx` | Exact decimal arithmetic and comparison | `PASS decimal 0.30` |
| `04_auditable_ai_provenance.znx` | Tracing, temporal checks and answer grounding | `PASS provenance LTL grounding` |
| `05_local_sqlite_rag_mcp.znx` | A callable tool backed by an in-memory store and document search | `PASS Delivery takes two days.` |

The benchmark separately prints elapsed times and whether each target was met. Millisecond counters can report zero for short work. Compare release builds on the same machine. To expose the last example to a local MCP client, start `zenox mcp serve proofs/05_local_sqlite_rag_mcp.znx` and call `lookup` with `{"question":"delivery"}`.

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
