# Zenox application lab • from a payslip to a signed package

## Lesson 0 • Absolute basics

Open Zenox Studio, choose New, and save the file as `main.znx` in an empty folder. Press F6. You can also run `zenox run main.znx` in that folder. A printed line appears between two dividers. The examples show just the lines between them.

### 0.1 • Your first payslip

A line starting with `#` is a note to the reader. `print()` displays a blank line. Put text inside quotes and numbers outside. The equals sign gives a value a name. Multiplication happens before printing.

```znx
print("Hello, Zenox!")
name = "Mina"
hours = 3
rate = 12
print(name, "earned", hours * rate)
```

```output
Hello, Zenox!
Mina earned 36
```

Change hours to 4. The second line becomes `Mina earned 48`. Try changing `3` to `"3"`. The second form is text. Convert numeric input with `int` before calculating.

### 0.2 • Read an answer

Run this example in Studio or a terminal. Type Mina, press Enter, type 4 and press Enter. Each call to input reads one line. Quoted prompts below end with a space.

```zenox
name = input("Name? ")
hours = int(input("Hours? "))
print(name, "earned", hours * 12)
```

The interactive transcript includes your two answers.

```console
Name? Mina
Hours? 4
Mina earned 48
```

A blank number cannot be converted. Try entering an empty line, read the caret in the error, then rerun with a whole number. To recover inside a program, wrap conversion in `try` and handle the error with `catch err`.

### 0.3 • Process a day of orders

A list preserves order. Its first item is at index zero. A dictionary looks up values by key. A function names a reusable calculation and `return` sends its answer back to the caller. The annotations here identify an integer input and a text result.

The colon starts a block. Indent its lines by four spaces. A conditional tests branches in order and executes only the first matching one. A for loop visits every item. A while loop checks its condition before each pass.

```znx
def category(n: int) -> str:
    if n < 0:
        return "refund"
    elif n == 0:
        return "free"
    else:
        return "sale"

orders = [12, 0, -2]
totals = {"balance": 0}
for amount in orders:
    print(category(amount), amount)
    totals["balance"] = totals["balance"] + amount
i = 2
while i > 0:
    print("Closing in", i)
    i = i - 1
print("Balance", totals["balance"])
```

```output
sale 12
free 0
refund -2
Closing in 2
Closing in 1
Balance 10
```

Trace the balance by hand. It goes from 0 to 12, stays at 12, then falls to 10. The loop subtracts one from i so it eventually stops. Add a sale of 7 and predict the new balance before pressing F6. Change `==` only when you mean to compare two values.

### 0.4 • Practice without a template

Write a function that returns the larger of two values. Call it on the first and last items of `[4, 1, 9]`. Print the result and check that it is 9. Then try an empty list. Decide what the function should do when the input has no items, and check `len(items)` before indexing.

## Workshop 1 • Exact checkout arithmetic

A shop charges 5% tax on an entire order. Enter all prices as decimal strings and round the tax once at the invoice boundary. Choose the rounding policy required by your business before deploying. This exercise uses fictional rates.

```znx
def checkout(prices):
    total = std.decimal.new("0")
    for price in prices:
        total = std.decimal.add(total, std.decimal.new(price))
    tax = std.decimal.round(std.decimal.mul(total, std.decimal.new("0.05")), 2)
    print("Subtotal", std.decimal.to_str(total))
    print("Tax", std.decimal.to_str(tax))
    print("Due", std.decimal.to_str(std.decimal.add(total, tax)))

checkout(["19.95", "3.05", "2.00"])
```

```output
Subtotal 25
Tax 1.25
Due 26.25
```

To make this a terminal application, replace the last line with `checkout(split(input("Prices separated by spaces? ")))`. Enter `19.95 3.05 2.00`. The three printed totals stay the same. Try a zero-price item. The subtotal should stay unchanged. A production checkout should reject malformed or unauthorized negative entries before charging anything.

## Workshop 2 • Answer questions from SQLite

Build a tiny returns desk. Store two articles by key, then index each article in one retrieval collection. Ask a short question and keep the winning document ID alongside the answer. In-memory SQLite keeps this exercise local.

```znx
@require(net=false, fs="read_only")
db = znx.db.open(":memory:")
db.put("returns", "Returns are accepted within 30 days.")
db.put("delivery", "Delivery takes two days.")
for key in ["returns", "delivery"]:
    znx.rag.index(db, "help", key, db.get(key))
question = "Returns accepted within"
matches = znx.rag.search(db, "help", question, top_k=1)
answer = db.get(matches[0].doc_id)
print("Source", matches[0].doc_id)
print(answer)
print("Grounding", znx.eval.score_faithfulness(answer, [answer]))
```

```output
Source returns
Returns are accepted within 30 days.
Grounding 1.0
```

The answer is an extract from the retrieved article. The score measures word overlap with the supplied evidence. It cannot tell whether an outdated article is true. Change the query to `Delivery`, confirm the source switches, then add a real policy check for low scores. For persistence, choose a project database and request write access only when the project owner permits it.

## Workshop 3 • Fit a line and check an unseen input

Fit y = 2x + 1 with three input rows and one output column. A weight controls the slope and a bias controls the intercept. Start both at zero. Each update returns new parameters and the loss measured before the update.

```znx
inputs = [[0], [1], [2]]
targets = [[1], [3], [5]]
w = std.tensor.zeros([1, 1])
b = std.tensor.zeros([1])
losses = []
repeat 30 as epoch:
    step = std.tensor.train_step(w, b, inputs, targets, lr=0.15)
    w = step.weights
    b = step.bias
    append(losses, step.loss)
print("Updates", len(losses))
print("Loss fell", losses[-1] < losses[0])
print("Prediction for 3", round(3 * w[0][0] + b[0], 1))
```

```output
Updates 30
Loss fell True
Prediction for 3 7.0
```

The prediction at 3 is a holdout check. Repeat with a learning rate of 0.03. Inspect the unrounded error as well as the printed prediction. In Zenox Notebooks, put `losses` alone in a final cell, hover over points and export the chart as SVG. Restart the kernel between experiments to avoid carrying old weights forward.

## Workshop 4 • Review a purchase with three agents

Give each worker a different amount. The offline model returns a typed result. A 60% vote needs agreement from at least two of three workers. Record how the final decision was assigned inside a trace block.

```znx
@require(net=false, fs="none")
schema Review: approved: bool
agent Reviewer(amount: int) -> Review:
    model = "local:default"
    prompt = "Review a purchase"
with budget(tokens=2000):
    swarm Panel(workers=3):
        task: Reviewer(20 + worker).approved
        consensus: weighted_vote(min_confidence=0.6)
trace:
    decision = Panel
    evidence = why(decision)
print("Consensus", decision)
print("Traced", bool(evidence))
```

```output
Consensus False
Traced True
```

The built-in reviewer supplies deterministic test values. It has no real purchasing expertise. Inspect `evidence` in a notebook or pause after the trace and type `.why decision`. A successful trace shows how the value was produced. It cannot certify a purchase. Test the voting rule separately by using `task: worker < 2`.

## Workshop 5 • Publish a signed .znxpkg

Use an empty, private workspace. Create a subfolder named fees. In it, save this first file as `lib.znx`. The CLI supplies a minimal policy if the package has no manifest.

```zenox
def total(price: int, count: int) -> int:
    return price * count
```

In the parent workspace create `shop.znx`. Run this file after installation.

```zenox
import fees
print("Invoice", fees.total(9, 4))
```

Run the following commands from that parent workspace. Key generation creates local owner files. Keep the secret key private and out of source control. For a third-party package, obtain the trusted public key over an independent channel.

```shell
zenox vault keygen
zenox vault sign
zenox publish fees --out fees.znxpkg
zenox add fees.znxpkg --trusted-key vault_owner.pk
zenox run shop.znx
```

The native CLI prints these messages in sequence. The last line appears inside the program dividers.

```output
Vault keys ready in ./vault_owner.pk
Signed [vault] in leakage.fing
Published fees.znxpkg
Verified and installed fees
Invoice 36
```

Inspect the pinned SHA3-256 digest in the dependency table. Run `zenox vault verify` after installation. If verification fails, obtain a clean archive and verify the owner's key before trying again. Never re-sign a stranger's changed policy simply to clear a diagnostic.

## Language comparison • Build the same help desk four ways

Compare the work needed to deploy Workshop 2 with signed policy, a typed response and a trace. Zenox combines indentation and direct calls with a Rust runtime and native numerical kernels. Executing a Zenox loop still has interpreter overhead. A compiled Rust or C++ loop may run faster. The advantage here is the number of separate integrations the team must maintain.

| Choice | Concrete implementation | Where Zenox saves work | When to prefer the other language |
|---|---|---|---|
| Python | sqlite3, an embedding package, validation models, a policy wrapper and tracing hooks | Use znx.db, znx.rag, schema and trace in one program with a verified manifest | Research with an existing Python ML stack |
| Rust | A SQLite crate, a search index, Serde types, signature verification and explicit access checks | Reuse the Rust kernels and express the pipeline in a short script | Predictable low-level latency and compile-time ownership guarantees |
| C++ | SQLite bindings, typed response parsing, a signing library and resource management | Managed values and checked operations reduce manual lifetime work | Existing device libraries and carefully optimized native loops |
| JavaScript | A browser or Node runtime, a storage adapter, schema library and policy enforcement | One project policy for the native CLI, notebooks and agents | Rich browser interfaces and existing web applications |

For an offline document reader, declare `@require(net=false, fs="read_only")` and sign a matching [vault]. Both layers must allow an effect. Narrow permissions further for untrusted steps. ML-DSA-65 authenticates the signed policy against a trusted key. It does not make the documents accurate. A separately permitted native worker remains a separate trust boundary.

To evaluate speed fairly, give each version the same documents, queries, data types and output checks. Record toolchain versions, cold startup, median and tail latency over repeated warm runs, and peak memory. Separate index building from search. Compare failures too, including a denied write and a changed manifest. No universal speed ranking follows from a language name.

## Post-bootstrap ecosystem guide

Bind a function with `double = fn(x) => x * 2`. Both `double(4)` and `map([4], double)[0]` produce `8`. A function can also return a lambda that remembers local values. A callback runs within both its original permissions and the caller's current permissions, and spends the caller's budget.

Use `std.df.filter(orders, fn(r) => r.qty >= 2)` to keep qualifying rows. A callback filter materializes any pending operations before running the predicate. The result keeps its columns even when empty. `len(orders)` counts rows, `"city" in orders` tests columns, and `"Sialkot" in cities` tests list elements. A numeric conversion accepts one numeric field or cell, numeric text or UTF-8 bytes. `int(std.decimal.new("-3.75"))` truncates toward zero.

For four lanes, use `std.simd.f32x4(1, 2, 3, 4)` or `std.simd.f32x4([1, 2, 3, 4])`. The same rule applies to `i32x4`. In `std.struct.pack` and `unpack`, `"<I H"` means the same as `"<IH"`. Start an empty circuit with `std.hdl.circuit("Adder")`. Use `std.hdl.and_gate(true, false)` to compute a bit, or `std.hdl.and_gate("a", "b", "out")` to describe a gate for the circuit's `gates` list.

Run a file with `zenox run example.znx`. Check the same source with `zenox-stage2 check example.znx`. The Python front end uses the Rust kernel executable for the scientific modules. In a separate wheel installation set `ZENOX_CORE` to the absolute path of the matching installed binary. The native kernels require no Python. Optional host drivers have separate setup below.

## Work with tabular data

```znx
@require(net=false, fs="none")
sales = std.df.from_rows([{"region":"west","value":3},{"region":"east","value":8}])
plan = sales.lazy().sort_by("value").filter("value",">",4)
rows = plan.collect()
print(from r in rows where r.value >= 5 select r.region)
```

A frame stores equal-length columns. Use `std.df.series(name, values)`, `select`, `filter`, `group_by`, `agg`, `sort_by`, `join` and `rows`. For example, `std.df.agg(sales.group_by("region"), {"value":"sum"})` returns one row per group. A lazy filter can move ahead of a sort. The query expression lowers to an iteration over frame rows. It does not generate an SQL query.

For project files grant `@require(fs="read_only")` and the corresponding vault ceiling. Read with `std.df.read_csv(path)`, `std.df.read_jsonl(path)` or `std.parquet.read(path)`. Writes require read-write access and enough disk budget. Pass a path followed by a frame to `std.df.write_csv`, `std.df.write_jsonl` or `std.parquet.write`. The Parquet codec supports flat nullable scalar columns, including UTF-8, numbers and booleans. Nested and unsupported types produce errors.

## Mathematics and simulation

| API | Working domain |
| --- | --- |
| `std.sym.simplify`, `diff`, `substitute`, `solve` | Single-variable polynomials with rational coefficients. Use `std.sym.diff("x^3 + 2*x","x")` for `3*x^2 + 2`. Solving supports linear and quadratic equations. |
| `std.sat.solve([[1,2],[-2]])` | CNF clauses with nonzero signed integer literals. Results are assignments with string keys or `None`. |
| `std.stats.mean`, `median`, `variance`, `stdev` | Numeric samples and population statistics. Seed `normal`, `uniform` and `monte_carlo` to repeat an experiment. Monte Carlo estimates the uniform sample mean. |
| `std.prob` | `sample` draws a Bernoulli event or categorical value. `posterior(prior, likelihood, alternative)` and `observe(prior, [likelihood, alternative])` implement binary Bayes updates. `infer([true,false,true],4096,7)` estimates a Bernoulli posterior mean with Metropolis sampling. |
| `std.neuro` | `lif(potential,current,leak,threshold,reset)` returns a spike flag and next potential. `stdp(weight,pre,post,rate,tau)` updates one weight from event times. |
| `std.quantum` | Up to 20 qubits. Assign results of `h`, `x` and `cx` back to the circuit. Inspect `statevector`, sample with `measure` or export with `to_qasm`. |
| `std.bio` | Sequence utilities for text, transcription, translation and global alignment. |
| `std.units` | `meters`, `seconds`, `kg`, `volts`, `watts` and explicit `add`, `sub`, `mul`, `div`. Direct incompatible constructor calls are checked statically, computed dimensions at runtime. |
| `std.simd` | `i32x4`, `f32x4`, `f32x8`, `dot`, `sum`, `min` and `max`. |
| `std.struct` | `pack(">HI", [256,42])` and `unpack` use explicit little-endian `<`, big-endian `>` or network `!`. Codes are b/B, h/H, i/I, q/Q and f/d. |
| `std.fixed` | Signed Q32.32 with checked range, wider intermediates and truncating multiplication and division. Construct from decimal strings with `new` and render with `to_str` or `to_float`. |
| `std.hdl` | Use `and_gate`, `or_gate`, `xor_gate`, `dff` or `circuit(name, inputs, gates, outputs)`. Combinational gates use name, op, a and b. D flip-flops consume a on a clock edge. Use `simulate_cycles`, `to_verilog` and `to_vhdl`. |

## Local state, views and media

```znx
actor Total(state, message):
    return state + message
view Caption(title):
    return std.ui.text(title, aria_label="Current total")
total = spawn_actor(Total, 0)
send(total, 4)
n = signal(ask(total, 5))
double = computed(fn() => n.get() * 2)
print(double.get())
n.set(10)
print(double.get())
print(std.ui.html(Caption(str(n.get()))))
```

Actors use synchronous state transitions. A full `channel(cap)` rejects another send and an empty channel rejects a receive. Use `atomic_int(initial).add(delta)`, `shared_state(value)` with get/set, and `cancel_token()` with cancel/cancelled. Computed values evaluate on demand in the intersection of their creation and read permissions. The view helpers produce accessible HTML for text, buttons, columns and rows.

Use `std.canvas.new(width,height)` and assign each returned canvas from `rect`, `line`, `chart` or `text`. Request `svg` for text and vector output, or `png` for raster shape bytes. `std.audio.tone(440,50,8000)` gives 400 samples. Combine equal-length arrays using `mix` and encode PCM with `wav(samples,rate)`. The ECS functions are `world`, `spawn`, `query` and `set`. A `std.spatial.scene()` stores parented three-component translations. Use `add(scene,name,position,parent)` and `position(scene,name)` for world coordinates.

## Signed host services

Use only host drivers installed by the machine owner. Set `ZENOX_HOST_PYTHON` to an absolute path to an interpreter with the Zenox wheel's `host` extras. Host workers run separately in isolated Python mode with an explicit environment. A project cannot supply a Python worker path. Denied requests must fail before program effects.

| Service | Authorization and operation |
| --- | --- |
| `znx.ffi.call("libm","sqrt",[16.0])` | Signed `allow_ffi=["libm"]` and `@require(ffi=["libm"])`. The audited ABI accepts one scalar for sin, cos, exp, sqrt or log. No arbitrary libraries, addresses or pointers. |
| `std.net.tcp("host:port",text)`, `std.net.udp` | Literal allowlisted destination in both net policies. One UTF-8 request and one bounded read. TCP applications needing a complete stream must supply their own framing. |
| `std.tensor.gpu_matmul(a,b)` | Signed `allow_bridge=["gpu"]` plus `@require(bridge=["gpu"])` and a positive GPU ceiling. Uses a fixed f32 WGSL compute kernel through wgpu. The percentage throttles batch submission and duty cycle. It is not an OS hardware utilization guarantee. |
| `std.audio.play(samples,rate)` | Signed audio bridge grant, a matching require directive, a local PortAudio output device and up to 30 seconds of bounded samples. |
| `std.net.serve(port,handler)` | Signed serve bridge grant and net grant for the exact loopback endpoint. Accepts one mutual-TLS HTTP/2 request. A declared function receives method, path and parsed JSON body. |
| `znx.cluster.submit("host:port",method,params)`, `znx.cluster.map(nodes,method,inputs)` | Signed cluster bridge and network grants. Sequential round-robin dispatch over mutual TLS, up to 64 jobs and a 16 KiB JSON frame in each direction per job. Reserve 32 KiB per job in a network budget. |
| `znx.sandbox.spawn_vm("sha256:…")` | Signed vm bridge grant. Requires an absolute host `ZENOX_PODMAN` executable and a locally preloaded image ID. This starts a restricted, networkless, read-only Podman container with dropped capabilities and a non-root user. |

For TLS set the host variable `ZENOX_TLS_HOME` to an absolute directory outside the project containing `ca.pem`, `cert.pem` and `key.pem`. Use a dedicated trust root, server certificates covering the exact host name or IP and client certificates intended for that service. Protect the private key with OS permissions. These transport identities are separate from the ML-DSA-65 vault signing identity.

## CLI workflows

- `zenox import-py file.py -o file.znx`, `zenox import-code --from ts|go|rust FILE -o file.znx` and `zenox import-c FILE -o file.znx` parse source without running it. The initial subset covers simple scalar return expressions and plain record declarations. Check results for differing numeric semantics, especially integer division.
- `zenox run app.znx --watch` repeats verification on source and policy changes. A signed owner is pinned for the watch session.
- `zenox snapshot build app.znx -o app.snap` and `zenox snapshot run app.snap` authenticate the linked program and its manifest binding. Snapshots are program archives for the current OS. They do not resume a running VM.
- `zenox sbom --format cyclonedx|spdx` writes a dependency report. `zenox vendor` stages verified packages. A `[licenses]` table may contain `allow=["MIT","Apache-2.0"]` and `deny=["GPL-3.0-only"]`. Sign again after editing the license policy.
- `zenox prove file.znx` checks polynomial equality contracts over mathematical integers. `zenox fuzz file.znx` enumerates small signed integer inputs. Neither result establishes correctness for all machine values.
- Use `bench "name":` blocks with `zenox bench file.znx --save baseline.json` or `--compare baseline.json`. `zenox profile file.znx` shows inclusive per-line wall times, token counts and peak serialized state sizes.
- `zenox doc file.znx --test` checks examples of the form `# >>> twice(2)` followed by `# 4`. `zenox migrate file.znx` checks the parsed tree before rewriting syntax aliases.
- Decorate declarations with `@platform("windows")`, `@platform("linux")` or `@platform("macos")`. Use `zenox --lang es check file.znx` to translate common diagnostics and labels. Other supported language codes are en, ur, zh, ar and fr.
- `zenox pack-assets assets -o assets.json` creates an indexed bundle of supported media with SHA3-256 hashes. `zenox build app.znx --target pwa -o site` exports a service worker, manifest, Wasm and the browser runtime. Serve the directory on localhost or HTTPS. Browser programs use the browser host's supported language subset.

## Current boundaries

The local actor runtime and mTLS job dispatcher have distinct APIs. Actors do not migrate between machines. Views currently render HTML and spatial transforms are data only. No headset runtime, hardware snapshot restoration, sub-millisecond startup guarantee or arbitrary language translation is included. The Python driver environment, device backends, server certificates and container runtime are optional host installations and are not embedded in the installers.

### Goals, search and trace checks

A goal is callable with one argument named `state`. Its score is the sum of a numeric utility and an optional reward that defaults to zero. Pass an agent's structured result to the goal, call it from a swarm task, or pass it as the utility callback to a planner. Inspect a bound score with `why(score_name)` to see the two contributions.

    goal Progress:
        utility state * 2
        reward 1
    result = simulate(branches=2, depth=3):
        always(step < 3)
        eventually(step == 2)
        until(step < 2, step == 2)
        score(Progress(step + branch), step + branch)
    print(result)

This prints `3`. Direct temporal statements observe each branch after each step. Indices start at zero. The first false invariant or broken hold fails immediately. The target of `eventually` and strong `until` must occur by the final step. A true target releases the hold on that same step.

Search callbacks run in isolated worlds under the caller's budget. They cannot use files, network, environment variables, shell, foreign bridges or MCP. Keep external effects for a separately authorized action after planning.

- `std.plan.astar(start_state, goal_fn, neighbors_fn, heuristic_fn)` returns the state path including the start, or an empty list for an unreachable goal. Use a nonnegative admissible heuristic with zero at the goal. Neighbors are unit-cost states or records like `{"state":"port","cost":3}`. Use a zero heuristic for Dijkstra search.
- `std.plan.mcts(root_state, actions_fn, step_fn, utility_fn, rollouts)` returns the most visited root action, or `None` when no action is possible. Supply legal actions for each state and an empty list for a terminal state. The transition receives state and action. Search uses UCB1 selection and reproducible rollouts up to 32 transitions. To look ahead from a saved world, call `cv_cong('1MB', "initial")` after setting `position`, then use `{"snapshot":"initial","key":"position"}` as the root. The initial read needs project read access. Rollouts restore private copies, leaving the live world unchanged.
- `std.plan.htn(["travel"], {"travel":["walk","walk"]}, 0)` validates the full ordered decomposition before applying each declared tool to the preceding state. Declare `tool walk(s: int) -> int:` with body `return s+1`. The result contains `actions` and final `state` (2 here).

### Bounded program search

Use `trial = znx.synth.verify_candidate("x*x", [[3,9],[4,16]])` and inspect `trial.passed`, `trial.score`, `trial.valid`, `trial.error` and `why(trial)`. Validity means the program could be evaluated. A correct solution also has score 1. A case can instead be `{"args":[2,3],"expected":5}` for a two-parameter function. The grammar accepts a pure expression over `x`, one expression assignment or a function with one return expression. Arithmetic, comparisons, conditional expressions, `abs`, `sqrt` and `len` are allowed. Imports, effects and arbitrary calls are rejected even in dead branches.

`znx.synth.evolve(["x+1"], [[3,5],[4,6]], 2)` searches single-operator and digit mutations, returning the best candidate with a history. Every trial is parsed, audited and metered separately. Limits include 2,048 bytes, 32 lines, 50,000 work units per candidate, 1,024 cases and 64 seeds or generations. Enclosing budgets may stop the search earlier. Nothing is installed or written back as code.

### Numeric and symbolic reference

- `std.complex.new(re, im)` returns a record with `.re` and `.im`. Use `add`, `sub`, `mul`, `div`, `conj`, `abs`, `arg`, `exp`, `log` and `pow`. `zeta(s, terms)` uses an Euler–Maclaurin tail for real part above −3, excluding the pole at 1. `l_series(coeffs,s)` evaluates a finite sum with indices starting at 1.
- `std.numtheory` also exposes its operations on `std.math`. Use `gcd`, `lcm`, `mod_pow`, `mod_inv`, `is_prime`, `next_prime`, `factorize`, `totient`, `mobius`, `von_mangoldt`, `prime_pi`, `legendre_symbol` and `bernoulli`. Fractions are exact strings. For educational short Weierstrass curves use `elliptic_add(P,Q,a,p)`, `elliptic_mul(k,P,a,p)` and `elliptic_order_mod_p(a,b,p)`. Points are pairs, infinity is `None` and modulus 0 selects rational coordinates for addition and multiplication. Point counting enumerates small fields.
- `std.linalg` takes real row matrices. Use `det`, `trace`, `inv`, `solve_linear(A,b)`, `rank`, `nullspace`, `eigenvalues`, `svd` (fields `u,s,vt`), `expm` and entrywise `norm(values,p=2)`. Compare floating results with a tolerance.
- `std.calculus` offers `diff_num(f,x,h)`, `integrate(f,a,b,steps)`, `grad`, `div`, `curl` and `laplacian` on vector arguments, `fft` and `ifft` on complex samples, and `ode_rk4(f,y0,t0,t1,steps)` returning the final state for a derivative `f(t,y)`. `ricci_step(metric_mat,dt)` uses a discrete Forman–Ricci step on symmetric edge weights with a zero diagonal.
- `std.graph.new(directed=false)` creates a graph. `add_edge(g,u,v,weight=1)` updates a named graph and returns it. Use `shortest_path`, `connected_components` (weak connectivity), `is_bipartite`, `chromatic_bound` (greedy upper bound), `euler_char` and `betti_numbers` over GF(2) on a list of simplices.
- `std.sym.expand`, `factor` (rational roots), `poly_gcd` and `resultant` use exact univariate polynomials. `std.sat.unsat_core` returns a deletion-minimal conflicting clause subset or an empty list. `all_solutions(clauses,limit)` enumerates distinct Boolean assignments up to the requested limit. Signed nonzero integers represent literals.

## Confidential computing and audit evidence

The native software provider requires both `[vault].allow_tee = true` and `@require(tee=True)`. Check `znx.tee.status().hardware_backed` before relying on hardware isolation. This version always returns `False`. `znx.tee.attest(nonce)` signs a software quote with ML-DSA-65. Pin the provider's public key independently, verify the original decoded payload, check the executable and vault fingerprints, then consume the nonce once. `znx.tee.seal(value)` and `znx.tee.unseal(blob)` use AES-256-GCM and an account secret distinct from the vault owner's signing key. A new policy or key can make old data inaccessible.

Use `zenox run app.znx --provenance provenance.json` to export redacted event metadata, then `zenox audit-report --standard ai-safety --out review.html`. The `soc2` and `iso27001` profiles and JSON reports are also available. Reports describe local evidence and gaps. Independent reviewers must establish provenance authenticity, policy appropriateness and compliance. The source project includes detailed verification instructions in `docs/CERTIFICATION.md` and a reproducible comparison in `benchmarks/`.

## Handling runtime limits

Ordinary calls default to 1,000 frames. A `with budget(call_depth=64):` block limits nested calls to 64 frames. The accepted range is 1 through 1,024. Direct tail recursion reuses its frame, so give long-running loops a time or token budget too.

Use `try` and `catch err:` to inspect `err.type` and `err.message`. For example, after `q = channel(1)`, calling `q.recv()` in a single-threaded script raises `ChannelDeadlockError` because no sender can wake the receiver. A stalled worker with a time budget reports `BudgetExceededError`. Send before receiving in a single-threaded program. In a worker group, provide a matching peer and a deadline.

| Error | Recovery |
| --- | --- |
| `RecursionLimitError` | Check the base case or use an iterative algorithm. |
| `CyclicReferenceError` | Store a separate value or identifier instead of inserting an ancestor into its child. |
| `NumericDomainError` | Check divisors, logarithm inputs and the scale of training values. |
| `RegexComplexityError` | Simplify nested repetitions, reduce chunk overlap or process smaller inputs. |

Press Ctrl+C during a terminal loop to request cancellation. Keep deferred cleanup short. Deferred statements run in reverse order, and open SQLite transaction scopes roll back. The Playground uses cooperative cancellation in browsers with WebAssembly promise integration.
