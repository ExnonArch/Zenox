# Zenox | From first expression to a signed application

Desktop Suite 0.5.0 · Zenox language v6 · Core 0.5.0 · VS Code extension 0.5.0

Start by predicting the output of each example. Change one input, run it again, then explain the change with a test or a trace. The examples below show the exact program output inside the CLI dividers.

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

## 01 • Start in five minutes

Open Zenox Shell or run `zenox repl`. Type `6 * 7` and press Enter. The shell labels the result `int  42`. A blank line ends a compound statement. Tab completes names, Ctrl+R searches history, `.budget` reports remaining tokens and RAM, and `.exit` ends the session. History stays in memory.

Open Zenox Studio with `zenox studio`. Choose a folder you control and save the example as `main.znx`. Run with F6. In a terminal, `zenox check main.znx` checks it without running the program. Then use `zenox run main.znx`. The shorter commands `znx` and `rkm` use the same CLI.

```znx
@require(net=false, fs="none", shell=false)
def square(n: int) -> int:
    return n * n

with restrict(ram='128MB'):
    result = square(6) + 6
    verify result == 42 else print("Unexpected value")
    print("Zenox", result)
```

```output
Zenox 42
```

Change 6 to 7 inside square's call. The verification now prints its fallback. The value is 55. Change the test only after deciding which result you want.

> Start with a dedicated project folder. Without a manifest, Solo Mode permits network access and project reads and writes. Review downloaded scripts before running them. A minimal [vault] closes omitted capabilities.

## 02 • Desktop and offline workflows

Find the six installed apps through Windows Start, the Linux applications menu or macOS Spotlight. Setup and upgrades leave your Desktop clear. Windows uninstall removes older shortcuts that point to this installation.

| Action | How to use it |
|---|---|
| Zenox Shell | Find Zenox Shell in application search or use zenox repl --gui. Evaluate code with Ctrl+Enter. Select an earlier entry to reuse it. |
| Zenox Studio | Use zenox studio file.znx. F9 toggles a breakpoint on the current line. F5 launches or continues. F10 steps over a call. F11 steps in. |
| Notebooks | Choose Zenox Notebooks or run zenox notebook examples/training.znxnb. Run all from the beginning, then edit a cell and run just that cell. Restart to drop the session. |
| Zenox Docs | Open zenox docs or search the guide from a terminal with zenox docs std.tensor. |
| Zenox Package & Vault Manager | Choose the project folder in zenox manager. Review the manifest, save deliberately, then sign and verify. |
| Offline Playground | Run zenox playground or open playground/index.html. Open Edit vault, change a per-file limit and run again. The browser uses virtual files, in-memory SQL and a restricted virtual shell. |

In Zenox Notebooks and VS Code, selecting a later code cell runs any missing earlier code cells first, including unsaved code. Review the notebook before running a cell. The **Auto-ran prior cells** badge identifies setup work. Later runs reuse variables and open databases. Run earlier cells again after editing them, or restart the kernel for a clean session. In the desktop app, scroll horizontally for wide results and use the table's CSV or HTML save controls to export all rows.

Desktop sessions and the offline Playground default to **Unlimited** RAM and tokens in Solo Mode. Use **Solo limits** before starting a desktop run or kernel, or set per-file values in the Playground permissions panel. Use 0 to clear a Solo limit. Local and signed project vaults retain their own limits, and a budget block can still narrow them. Actual hardware and browser memory remain finite.

Studio reuses one Output pane. Run a normal script for interactive input. In the debugger try `.help`, `.locals`, `.globals`, `.vars`, `.inspect p.name`, `.stack`, `.why`, `.why score`, `.types`, `.budget`, `.stats`, `.breakpoints`, `.vault`, `.facts`, `.causal` and `.snapshots`. Inspection respects debugger privacy controls. Running a notebook cell does not save its source. Save each result separately as text, a CSV table, an SVG plot or JSON.

The browser cannot run a host process or read the host environment. Use the native desktop for operating-system capabilities. Network availability and browser cross-origin rules still apply to permitted remote requests. Local examples do not require a model server.

## 03 • Syntax, control flow and values

Use four spaces per indentation level, a colon before a suite and # before comments. A shebang can occupy line one. Lines continue inside (), [] and {}. A leading dot continues a method chain. Use double quotes for text and single quotes for resource quantities such as '256MB'. An unqualified container size is in MB. Use True, true or allow for a positive flag and False, false or deny for a negative one. None denotes an absent result.

Use `if`, `elif`, `else` or `x if test else y`. Boolean operators are and / &&, or / || and not / !. Arithmetic supports + - * / // %. Comparisons include == != < <= > >=. Use &, |, ^, << and >> for integer masks. Parenthesize bit tests. Dictionaries use | for a shallow union.

### Filter invoices

This script keeps positive amounts and calculates the total. An empty filtered list totals zero.

```znx
amounts = [120, -5, 40, 0]
paid = [n for n in amounts if n > 0]
print(len(paid), sum(paid))
```

```output
2 160
```

Use `repeat 10 as i:` for zero-based indices, `each x in items:` or `for x in items:` for values, and `while condition:` for a loop controlled by a changing condition. The keywords break and continue leave or advance the nearest loop. Label an outer loop with `@label outer` or `outer: while ...` and use `break outer` or `continue outer`. A generator-like range excludes the stop value.

Lists and strings accept negative indexes. Use `grid[r][c] = value` for mutation, `a,b = pair` or `[head,...tail] = items` for destructuring, and `{k:v for k,v in pairs if v > 0}` for filtering pairs. A tuple uses parentheses and commas.

## 04 • Functions, records and contracts

Create a named function with def. Parameters can be typed and calls accept positional or named arguments. A direct self-call in return position permits tail recursion. Use `fn(x) => expression` for an inline action. Bind a function with `double = fn(x) => x * 2`. Both `double(4)` and `map([4], double)[0]` produce `8`. A function can also return a lambda that remembers local values. A callback runs within both its original permissions and the caller's current permissions, and spends the caller's budget.

Use `std.df.filter(orders, fn(r) => r.qty >= 2)` to keep qualifying rows. A callback filter materializes any pending operations before running the predicate. The result keeps its columns even when empty. `len(orders)` counts rows, `"city" in orders` tests columns, and `"Sialkot" in cities` tests list elements. A numeric conversion accepts one numeric field or cell, numeric text or UTF-8 bytes. `int(std.decimal.new("-3.75"))` truncates toward zero.

For four lanes, use `std.simd.f32x4(1, 2, 3, 4)` or `std.simd.f32x4([1, 2, 3, 4])`. The same rule applies to `i32x4`. In `std.struct.pack` and `unpack`, `"<I H"` means the same as `"<IH"`. Start an empty circuit with `std.hdl.circuit("Adder")`. Use `std.hdl.and_gate(true, false)` to compute a bit, or `std.hdl.and_gate("a", "b", "out")` to describe a gate for the circuit's `gates` list.

Use imports such as `import helpers` and `from agents.weather import Forecaster` to share local modules. The loader checks cycles and the caller's permission ceiling.

```znx
schema Order: quantity: int, cents: int
@requires(order.quantity > 0, "positive quantity required")
@ensures(result >= 0, "negative price")
def invoice(order: Order) -> int:
    return order.quantity * order.cents
print(invoice(Order(quantity=3, cents=125)))
```

```output
375
```

A schema constructor creates a new instance. Reassignment checks the field type. Use an interface to declare required fields or method signatures. Declare a schema with `schema Vec(Point):` to check the interface. Restrict custom arithmetic to supported pure __add__, __sub__, __mul__, __div__ and __eq__ bodies. Type aliases use `type UserId = int`. Nested hints include list<int> and dict<str, float>.

An enum may list plain values or tagged payloads. A case can bind fields and test a guard. Put the wildcard last. Each enum, interface or schema accepts either comma-separated inline members or one member per indented line.

```znx
enum Outcome:
    Ok(value)
    Err(message)
match Ok(42):
    case Ok(n) if n > 0:
        print("Approved", n)
    case _:
        print("Check input")
```

```output
Approved 42
```

Use `raise ValueError("message")` for a failed expectation. Use try, catch err (or except err) and finally for recovery and cleanup. A SecurityViolation escapes untrusted handlers. Use defer at script or function scope for last-in-first-out cleanup. A postfix ? propagates a failing result to the caller. Use `parallel:` for independent assignments, then consume the results in source order.

## 05 • Built-ins at a glance

| Call | What to use it for |
|---|---|
| print(a, b, ...), input(prompt) | Print separated values or read one line in a terminal or Studio Run. |
| str(x), int(x), float(x), bool(x) | Convert a value. Check external input before converting. |
| type(x), type_of(x), isinstance(x, name) | Inspect a Zenox type or compare it with a string such as "int". |
| join(items, sep), split(text, sep) | Combine or split text. The default separator is a space. |
| trim(s), upper(s), lower(s), replace(s, old, new) | Clean input, fold case and substitute text. |
| startswith(s,prefix), endswith(s,suffix), find(s,sub) | Test boundaries or locate a substring. A failed find returns -1. |
| pad_left(s,width,char), pad_right(s,width,char) | Align columns with one padding character. |
| chr(code), ord(ch) | Convert between a Unicode scalar and its character. |
| range(stop), range(start, stop, step), len(seq) | Produce indices or measure a sequence. A step cannot be zero. |
| append(items,x), pop(items), push_front(items,x), pop_front(items) | Mutate the back or front of a list. Check for an empty list before removing. |
| slice(seq,start,end), reverse(seq), sort(items), unique(items) | Select a half-open range, reorder or deduplicate. |
| keys(d), values(d), merge(a,b) | Inspect or combine dictionaries. Right-hand keys win on collision. |
| set_item(c,key,v), delete_item(c,key) | Change or remove a keyed or indexed element. |
| contains(c,x), count(seq,x), any(items), all(items) | Test membership, count occurrences or combine truth values. |
| enumerate(items), zip(a,b) | Produce index/value pairs or align two sequences. |
| difference(a,b), intersect(a,b), union(a,b) | Compute set-style results from lists. |
| abs(x), min(items), max(items), sum(items), round(x,digits), pow(a,b), sqrt(x) | Numeric summaries and powers. min and max also compare separate values. |
| map(items,fn(x)=>x*2), filter(items,fn(x)=>x>0) | Transform or select each element. |
| reduce(items,fn(a,x)=>a+x,0), recurse(n,fn(f,x)=>1 if x<2 else x*f(x-1)) | Fold with an initial value or recurse within the active budget. |
| guard(condition,message) | Raise a ValueError if an invariant fails. |

## 06 • Trust, resources and keys

Create a project with `zenox init garden`. Change into garden. In leakage.fing, [zenox] describes the project, [vault] sets ceilings, [forge] constrains synthesis and installation, [dependencies] pins artifacts and [memory] controls snapshots. A minimal file can contain just this section.

```toml
[vault]
allow_fs = "read_only"
allow_shell = false
allow_net = false
allow_env = []
allowed_mcp = []
allow_bridge = []
max_ram = "512MB"
max_disk = "256MB"
```

Effective authority is @require ∩ [vault]. A nested with restrict narrows it further. Scope network access with origins, env with key names, mcp with server names and bridge with runtime names. A file path must resolve inside the project. Private signing keys stay inaccessible to scripts. Check a signed manifest before running a program. Omitted, whitespace-only and comment-only files continue the parent search.

Use `zenox vault keygen`, `zenox vault sign` and `zenox vault verify` in the project. Keep vault_owner.sk private and share the public key independently. A signature checks integrity against a key. Pin the expected public key with --trusted-key when identity matters. The local development flag --allow-unsigned-vault never legitimizes a bad signature.

> gain_access is a static top-level directive. A signed policy must explicitly delegate it with allow_gain_access. Untrusted input must never be used to generate such a declaration. Keep the default denial for sensitive projects.

The immutable policy form uses enforce and deny to impose additional limits. For example, deny shell removes shell authority. The names synthesize_dsl and sandbox_compile describe controlled synthesis paths in the design vocabulary. Do not treat them as unrestricted code execution APIs.

## 07 • Typed agents, tools and models

A tool is a typed function an agent may call. An agent declares model, prompt, optional tools and retries. For a single call write `prompt "Summarize" -> Report(model="local:default", retries=2)` or `prompt("Summarize", retries=2) -> Report`. A validation failure feeds the exact error into the next attempt. Exhausting retries raises AgentValidationError.

```znx
@require(fs="none", net=false, shell=false)
schema Verdict: approved: bool, reason: str
agent Auditor(item: str) -> Verdict:
    model = "local:default"
    retries = 2
    prompt = "Review {item}"
decision = Auditor("Invoice 17")
print(type(decision.approved), type(decision.reason))
```

```output
bool str
```

Offline synthesis demonstrates schema conformance. It cannot establish the truth of a financial or business decision. Test a real model on labeled data before relying on predictions. An mcp("name") tool needs an allowed server name and a trusted transport configuration.

## 08 • The seven AGI primitives

| Primitive | Why and how |
|---|---|
| simulate | Explore branches and depth. score(value) ranks branches. Omitting a score gives the default 1.0. |
| cause and intervene | Describe a directed influence with strength. Change a cause and query the modeled consequence. |
| cv_cong, cv_load, cv_merge | Save, restore or combine named memory. Give two sources and an optional target. Sizes such as '2GB', '256' and 512 are valid. |
| with budget | Bound ms, tokens, ram, disk or net. A halted assignment can become None. Test before using a partial answer. |
| swarm and consensus | Evaluate task per worker and vote. weighted_vote uses min_confidence. Standalone consensus accepts ranked or unranked candidates. |
| trace and why | Record dependencies and inspect the origin of a result. Keep sensitive values out of printed traces. |
| sync and verify | Bind a belief to observation(value, confidence), specify freshness, and use a verify fallback when evidence is insufficient. |

### Garden sensor simulation

An Atomspace concept names an entity. A fact records a predicate with optional confidence. A rule uses if and infer to derive new facts. Join premises with and to unify shared variables. A query retrieves the derived confidence. In this example the intervention changes the estimated chance of wet soil and the confidence combines that estimate with a sensor report.

```znx
@require(net=false, shell=false, fs="none")
concept Sensor
fact Reporting("garden", confidence=0.95)
rule available(place):
    if Reporting(place) -> infer Available(place)
report = query Available("garden")

cause Rain -> WetGround (strength=0.8)
risk = intervene(Rain=True) -> query WetGround
with budget(ms=2000, tokens=400, ram='32MB'):
    best = simulate(branches=4, depth=2):
        score(branch + step)
    swarm Vote(workers=4):
        task: worker % 2
        consensus: weighted_vote(min_confidence=0.5)

trace:
    confidence = report * risk
    explanation = why(confidence)
belief Ready = sync(observation(confidence > 0.5, report), refresh_ms=100, min_confidence=0.9)
verify Ready else print("Replan")
cv_cong('1MB', "garden_demo")
cv_load("garden_demo")
print(best, Vote, risk, confidence)
```

```output
4 0 0.8 0.76
```

A tied worker vote resolves deterministically here. The calculation uses declared causal strengths. It does not discover causation from historical data.

Enable allow_burst=True only where [forge] permits requests. Normal and burst ceilings include max_ram, burst_ram, max_disk and burst_disk. The [memory] on_full policies are compress, spill_disk, request_burst and compress_then_spill. Disk spill also needs filesystem access. Keep snapshots separate from keys and personal data.

## 09 • std.math, std.decimal and std.bytes

Use std.math.pi and std.math.e as constants. floor(x), ceil(x), sin(x), cos(x) and log(x) handle real arithmetic. rand_int(min,max) includes both endpoints. rand_float(), choice(list) and shuffle(list) introduce randomness. Keep deterministic tests independent of individual draws.

For signed 64-bit integers, checked_add(a,b), checked_sub(a,b) and checked_mul(a,b) report overflow safely. saturating_add and saturating_sub clamp. wrapping_add wraps. For money, start from decimal strings. std.decimal.new(value), add(a,b), sub(a,b), mul(a,b), div(a,b,precision), round(value,digits) and to_str(value) keep decimal rounding explicit.

```znx
a = std.decimal.new("0.1")
b = std.decimal.new("0.2")
print(std.decimal.to_str(std.decimal.add(a, b)))
```

```output
0.3
```

For binary records use std.bytes.new(size), from_str(s), to_str(b), read_u32_le(b,offset), read_u32_be(b,offset), write_u32_le(b,offset,val) and write_u32_be(b,offset,val). Reads and writes must fit inside the buffer. Pick the byte order required by the file format.

## 10 • std.json, std.text, std.net and std.fs

| Module | Entry points and constraints |
|---|---|
| std.json | parse(raw_str) and stringify(obj,pretty=false). HTML at a JSON endpoint usually means the wrong URL or a redirect. |
| std.text | chunk(text,size=512,overlap=64), regex(pattern,text), template(tpl,vars_dict), hash_sha3(data). Keep overlap smaller than size. |
| std.net | get, post, put, delete, json and stream. Supply url, optional body, headers, params, json, timeout or timeout_ms and chunk_size where applicable. Set allow_redirects explicitly. Every destination needs permission. |
| std.fs | read(path), write(path,content), append(path,content), exists(path), list_dir(path), glob(path). Read-only permits queries. Writes need read_write and disk headroom. |

### Summarize a shipment

```znx
raw = "{\"items\":[3,5,7]}"
shipment = std.json.parse(raw)
print("Units", sum(shipment.items))
```

```output
Units 15
```

## 11 • std.env, std.sys and std.time

std.env.has(key) checks presence and std.env.get(key,default) retrieves an authorized value. Keep secrets out of logs and notebooks. Use std.sys.args() for arguments after --, std.sys.platform() for the runtime platform and input(prompt) for a line of text. Prefer the dedicated filesystem, network and bridge functions to shell execution.

std.time.now_ms() returns an epoch timestamp. std.time.elapsed_ms(start_ms) measures time since an explicit timestamp. std.time.elapsed_ms() and std.time.uptime_ms() measure milliseconds since this program or notebook session started. Use either at any line for a running total. std.time.iso_now() formats UTC and std.time.format_date(ts_ms,fmt) formats a timestamp. std.time.sleep_ms(ms) waits within the active time budget.

## 12 • std.tensor and training

Allocate with zeros(shape), ones(shape) and randn(shape,seed). Change dimensions with reshape(t,shape) or transpose(t). Use matmul(a,b) for a matrix product and add(a,b) or mul(a,b) for elementwise operations. Check dimensions before an expensive run.

For vectors, std.tensor and std.math expose dot(a,b), cosine_sim(a,b), cosine(a,b), normalize(a), top_k(values,k), mean(values) and std_dev(values). Apply relu(t), sigmoid(t) or softmax(t). Use mse_loss(pred,target) for regression and cross_entropy(logits,target) for classification.

```znx
features = [[1, 2], [3, 4]]
weights = [[3], [2]]
print(std.tensor.matmul(features, weights)[1][0])
```

```output
17.0
```

The cell sequence in examples/training.znxnb fits y = 2x + 1. train_step(weights,bias,inputs,targets,lr) performs a forward pass and an analytical SGD update. Rebind model.weights and model.bias each step and record model.loss. Compare two learning rates from freshly reset kernels. Inspect the list of losses as a chart, compare the SQL rows and read why(passed).

## 13 • znx.edge, znx.db, znx.rag and znx.eval

Use znx.edge.load("local:default") or a builtin: handle for deterministic offline behavior. A file-backed .onnx or .gguf model needs an appropriate backend and a readable project path. Optional Python providers support external runtimes. fast-llm also selects an offline option when configured that way.

Use znx.db.open(":memory:") for a transient database. Persistent databases respect the policy's filesystem mode. Bind parameters in db.query(sql,params) or db.execute(sql,params). Use with db.transaction() for related writes and db.put(key,value) and db.get(key) for documents.

```znx
db = znx.db.open(":memory:")
db.put("last", {"units": 15})
print(db.get("last").units)
```

```output
15
```

For a local question-answering service, split text into passages. Call znx.rag.embed(text,model) for a vector or index(db_handle,collection,doc_id,text,metadata) to persist it. Retrieve with search(db_handle,collection,query,top_k) and reorder with rerank(query,candidates,top_k). Use separate collections for unrelated corpora.

Use znx.eval.assert_schema(data,SchemaType), exact_match(a,b), score_faithfulness(answer,context_chunks) and benchmark(fn_or_agent,inputs,runs). A single string or a list can supply context. A lexical score is an indicator of overlap. Check unsupported claims independently.

## 14 • Plugins, bridges and distributed tools

znx.wasm.load(path) creates an isolated plugin. plugin.call(name,args...) supplies explicit values. Host imports are denied by default. Budget the call and verify what the exported function accepts.

znx.bridge.python, znx.bridge.node, znx.bridge.jvm and znx.bridge.dotnet take a project path, a method and JSON-compatible arguments. Require matching allow_bridge and @require(bridge=[...]) grants. Workers run in separate processes with stripped environments and timeouts. Run only trusted worker programs. Process separation alone does not sandbox arbitrary host code.

Use znx.mcp or mcp("server") to access tools through an allowed server. Review both the server command and the data a tool sends. Keep the allowed_mcp list narrow. An agent can pass tools=[...] and retries independently of its own typed parameters.

## 15 • Test, debug, sign and ship

1. Add a test block such as `test "totals":` with an indented `guard(sum([2,3]) == 5, "wrong sum")`. Run `zenox test .` to isolate test budgets.
2. Use `zenox fmt --check main.znx`, `zenox fmt main.znx`, `zenox ast-query main.znx --kind calls` and `zenox check main.znx --json`. The diagnostic header locates the error. Read the caret and Fix line before editing. Resolve a denied effect by narrowing the operation first.
3. Run `zenox publish my_pkg --out my_pkg.znxpkg` from the signing workspace. A package can contain lib.znx and its own policy. Use `zenox add my_pkg.znxpkg --trusted-key vault_owner.pk` and `import my_pkg`. Check archive identity before trusting the signer.
4. Use `zenox install` or `zenox install -r leakage.fing` to restore pinned dependencies. Inspect the SHA3-256 digests. Use `zenox upgrade --check` before a signed update.
5. Build with `zenox build main.znx --target native -o demo.exe`. On Unix choose an executable name without the suffix. The python target needs the Zenox Python runtime. Distribute the wasm target with its generated host.
6. Use `zenox-stage2 check main.znx`, `zenox-stage2 run main.znx` and `zenox-stage2 build main.znx --target native -o demo.exe`. These commands honor your project vault.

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

## 16 • Choosing a language for a workload

Consider a support agent that reads a local article, returns a typed answer, retries invalid responses and records how the answer was obtained. The comparison measures what is available together in the language and its bundled tools. It makes no throughput or latency claim.

| Criterion | Zenox | Python | Rust | C++ | JavaScript |
|---|---|---|---|---|---|
| Typed model replies | schema + prompt with retries | Validation library or application checks | Typed deserializer and retry logic | JSON binding and retry logic | Schema validator and promise retry logic |
| Per-script authority | Signed vault and narrowing scopes | Host policy or isolated process | Explicit API design and OS controls | Host policy and OS controls | Browser origin rules or server host policy |
| Work limits | Token, time and resource scopes | Timers and execution supervisor | Runtime limits or cancellation | Timers and execution supervisor | Worker cancellation and host limits |
| Explanations | trace, why and modeled interventions | Instrumentation libraries | Structured event libraries | Instrumentation hooks | Logging and tracing tools |
| Local delivery | Native runtime and embedded program | Environment or frozen app | Compiled native executable | Compiled native executable | Browser or bundled runtime |
| Strong fit | Auditable, bounded agent workflows | Research, scientific libraries | Systems code and explicit ownership | Low-level engines and existing native assets | Interactive web applications |

Zenox can reduce integration work when one application needs typed model output, policy checks, provenance and a bounded simulation. For a fair performance study, hold the data, model, hardware and accuracy target constant. Record cold starts, warm medians, tail latency and peak memory. Use an optimized native baseline before claiming a speed advantage.

## 17 • Practice projects

Beginner • Replace the invoice list with a JSON order. Add a failing test for negative quantities. Intermediate • Index a local manual in an in-memory database and inspect the three nearest passages. Advanced • Run a simulation with a fixed budget, retain provenance and compare two models against the same answer key. Release • Sign a package, import it in an empty project, inspect a failed policy check, and reproduce the build from a clean folder.

## 18 • Install, update and remove the desktop suite

The suite version is 0.5.0. The language engine reports 0.5.0. Review the installer before running it. While the repository is private, sign in with `gh auth login` and use the authenticated command for your platform. Anonymous downloads require a public release.

**Windows x64** in PowerShell

```powershell
(gh api -H "Accept: application/vnd.github.raw+json" repos/ExnonArch/Zenox/contents/scripts/get_zenox.ps1 | Out-String) | iex
```

For anonymous access use `irm https://raw.githubusercontent.com/ExnonArch/Zenox/main/scripts/get_zenox.ps1 | iex`.

**Linux x64 and macOS on Intel or Apple Silicon** in a shell

```sh
gh api -H 'Accept: application/vnd.github.raw+json' repos/ExnonArch/Zenox/contents/scripts/get_zenox.sh | sh
```

For anonymous access use `curl -fsSL https://raw.githubusercontent.com/ExnonArch/Zenox/main/scripts/get_zenox.sh | sh`. The bootstrap checks the platform archive against SHA3-256.txt. On Unix this requires OpenSSL with SHA3 or Python 3. Restart your shell after installation. An extracted portable archive can also run directly.

Keep code, notebooks, databases and owner keys in project folders or `~/.zenox/data/`. The installation directory holds the binaries, desktop suite, Playground and handbook. Choose one installation method per machine.

| Installation | Upgrade | Clean removal |
| Windows setup | Run the wizard again. It uses the registered location. | Settings → Apps → Installed apps → Zenox → Uninstall. Use the original account and elevation. |
| Linux or macOS archive | Run the installer again using the same account. | Run `~/.local/bin/zenox-uninstall`. |
| Debian package | Install the next .deb with apt or dpkg. | Run `sudo apt remove zenox`. |
| macOS package | Install the next .pkg. The receipt is `dev.zenox.pkg.suite`. | Run `sudo /usr/local/bin/zenox-uninstall`. |

**Check the installation.** Run `zenox doctor` from the project you want to inspect. It checks PATH, all six launchers, the Stage-2 host and its SHA3-256 payload, the handbook, the offline Playground, the active vault and its dependencies, the default HTTPS browser, editor associations and the GitHub release channel. It never starts the inspected compiler or opens a URL in a browser.

Use `zenox doctor --offline` to skip GitHub. Use `zenox doctor --offline --json` in CI and inspect `healthy` and the individual `checks`. A missing component, damaged compiler or invalid signature exits with status 1. A PATH conflict, missing optional association, unsigned local vault or inaccessible channel gives a warning. Solo mode skips vault validation. Use `--manifest FILE --trusted-key FILE` to pin the expected owner. For release authenticity, verify the signed inventory with `zenox upgrade --check --release-dir DIR`.

**Check an invoice.** `std.decimal.new("12.50") * 4 + std.decimal.new("18.25") * 2 == std.decimal.new("86.50")` evaluates to `True`. The operators `+`, `-`, `*`, `/` and numeric comparisons accept a decimal or an integer on either side. Construct decimal amounts from strings. A schema can implement `__add__`, `__sub__`, `__mul__`, `__div__` (or `__truediv__`) and `__eq__`. Use local bindings and deterministic `std.math` or `std.decimal` calls. File reads, network calls and random draws are rejected.

`zenox --version`, Zenox Shell and Studio use a daily background update check. Offline launches use the last available result. Set `ZENOX_NO_UPDATE_CHECK=1` to disable notifications. Run `zenox upgrade --check` to compare suite versions. Use `zenox upgrade` for the latest release or `zenox upgrade --version v0.5.0` to select a stable tag. For private downloads supply a read-only token through `ZENOX_GITHUB_TOKEN` on the trusted host. Never put it in a script or manifest. Close other Zenox processes first. System packages need administrator rights.

Suite updates authenticate SHA3-256.txt using its ML-DSA-65 signature in SHA3-256.sig before applying a newer version. To verify an offline release, put the inventory, signature and platform asset together and run `zenox upgrade --version v0.5.0 --release-dir DIR --check`. This checks the bytes even for the installed version. A same-version refresh uses the installer. The separate `--manifest-url` option retains the single-binary signed update format.

## 19 • Connect a tool or notebook

Save the following as `math.znx`. Start the server with `zenox mcp serve math.znx`. Only JSON-RPC messages travel over standard input and output. The server publishes declared tools and skips unrelated top-level actions.

```znx
tool total(a: int, b: int) -> int:
    return a + b
```

For HTTP use `zenox mcp serve math.znx --transport http --port 8765`. The loopback endpoint is `http://127.0.0.1:8765/mcp`. Use a fresh bearer token for the session. For a native client configure matching host variables `ZENOX_MCP_URL` and `ZENOX_MCP_TOKEN`. The server prints a temporary token to stderr when none is configured. Keep it private. Cross-origin browser requests are refused.

For stdio, declare a trusted binding in the client project's leakage.fing. Use an absolute path for the worker. A local Zenox server can also take a tool file relative to the client project root. To test an explicitly unsigned development vault, run the client with --allow-unsigned-vault. It passes that option to a local Zenox stdio server only. HTTP and unrelated workers receive no additional flag. Signed policies and pinned owner keys still undergo verification.

The static checker, LSP and VS Code provide diagnostics and signatures for znx.mcp.connect and the znx.tee methods status, attest, seal and unseal. Both the source and the vault must authorize the capability. A worker runs as a separate host process and must be trusted. Review its own vault too.

```toml
[vault]
allow_mcp = ["math = /opt/zenox/bin/zenox mcp serve /projects/tools/math.znx"]
```

```znx
@require(mcp=["math"])
server = znx.mcp.connect("math")
trace:
    answer = server.call_tool("total", {"a": 8, "b": 13})
    print(answer)
    proof = why(answer)
```

The answer is 21. The manifest also accepts `allowed_mcp`. Use just one spelling. A URL binding additionally requires network permission for its destination. Methods include `list_tools()`, `call_tool(name, args)`, `read_resource("zenox://vault")` and `get_prompt("review")`. With a trusted notebook, use `zenox mcp serve examples/training.znxnb` and call `run_notebook` to run the saved cells in order in a fresh session. The server accepts no arbitrary source or file paths over RPC.

## 20 • Report a problem privately

Run `zenox report app.znx "Unexpected type error" --out issue.json` to inspect code without executing it. The local report uses a redacted statement, diagnostic category, location and version information. Keep names and secrets out of the description. Read the file before sharing it. Add `--open` to prepare a GitHub draft. You decide whether to send it.

With `--open`, the report pre-fills the compiler issue form. Check the redacted details and submit it yourself. After an internal compiler panic, use `zenox bug` to inspect the local crash report and `zenox bug --open` to open a draft. Report vulnerabilities privately. Error counting is off by default. Use `zenox telemetry on`, `zenox telemetry status` and `zenox telemetry off`. Counts stay in `~/.zenox/data/error-counts.json`.

With the Python wheel or a developer checkout and Stage-2 beside the CLI, run `zenox fuzz --differential rust/fuzz`. The harness generates bounded test programs and compares output, normalized diagnostic locations and sandbox verdicts across Rust, Python and Stage-2.

## 21 • Exact amounts and everyday helpers in 0.5.0

Use decimal strings for prices. An integer quantity can appear on either side of a decimal operator.

```znx
unit = std.decimal.new("0.10")
shipping = std.decimal.new("0.20")
total = 3 * unit + shipping
print(total, total == std.decimal.new("0.50"), 1 - total)
print(std.text.upper(strip("  paid  ")))
```

```text
0.5 True 0.5
PAID
```

Decimals support `+`, `-`, `*`, `/`, `==`, `!=`, `<`, `<=`, `>`, and `>=`. Division rounds to 34 decimal places, with ties to even. Use `std.decimal.div(a, b, precision)` for another precision. Convert text explicitly with `std.decimal.new`. Mixing a decimal with a binary float raises an error.

A schema can define `__add__`, `__sub__`, `__mul__`, `__div__`, and `__eq__`. Use two operands of the same schema, local intermediate values, deterministic math and decimal operations, and a final return. I/O, network requests, and random sampling are forbidden. Interface checks follow chains of type aliases. A declaration like `goal "deliver":` names the same goal as `goal deliver:`. Pass either `"deliver"` or `["deliver"]` to `std.plan.htn`. Every leaf must name a declared tool. Read the ordered tool names from `result["actions"]`.

| Call | Result |
| --- | --- |
| `std.fixed.new(value, scale)` | A Q32.32 value. Optional scale rounds the input to 0–26 decimal places before conversion. |
| `std.prob.normal(mean, std_dev)` | One normal sample. A zero deviation returns the mean. |
| `std.neuro.lif_step(v, i, threshold, decay)` | A record with `spike` and `potential`. A spike resets the potential to zero. |
| `std.bio.gc_content(seq)` | Fraction of G or C characters in a nonempty nucleotide string. |
| `std.spatial.distance_3d(p1, p2)` | Euclidean distance between two three-element coordinate lists. |

Both top-level and `std.text.` forms work for `trim`, `strip`, `upper`, `lower`, `replace`, `split`, `join`, `startswith`, `endswith`, and `find`. For example, `std.text.join(std.text.split("A/B", "/"), ",")` returns `"A,B"`.

### Check and build from any folder

`zenox --version` reports `Zenox 0.5.0 (native-rust)`. Stage-2 reports `Zenox 0.5.0 (stage2)`. MCP advertises version 0.5.0. Use `zenox upgrade --check --release-dir DIR` to select the highest stable installer version locally and verify its signed inventory and platform checksum. Without a token the private channel message describes the local version only. Set `ZENOX_GITHUB_TOKEN` for an authenticated online check.

`zenox fuzz --differential DIR` needs Stage-2 beside the executable and a Python 3.11+ interpreter with the Zenox wheel or a source checkout. Use `ZENOX_ROOT` for the checkout and `ZENOX_PYTHON` to select the interpreter. The command runs the generated cases in a temporary sandbox.

Closed scalar functions with arithmetic, branches, and self-calls use indexed slots. A cached subtree still consumes the full token and depth allowance. Debugging, tracing, and unsupported operations use the regular evaluator. For direct Rust lowering use a matching Rust toolchain and a built Zenox core, then run `zenox build fib.znx --target native --emit-rust fib.rs -o fib-app`. Set `ZENOX_NATIVE_SDK` to the matching Cargo profile directory if it is outside the checkout. The optional source path must be a new file. Without the SDK, a normal native build uses the standalone guarded runtime and its slot evaluator.

## 22 • Try a program before you create a file

Run `zenox start` in the project directory. Enter each line below. A simple statement runs immediately. A blank line after a block, or `.run` on a line by itself, submits the block. The session remembers definitions and values without replaying previous output.

```znx
def shipping(total: int) -> str:
    if total >= 50:
        return "free"
    else if total >= 20:
        return "standard"
    else:
        return "small order"

print(shipping(25))
```

The result is `standard`. Replace `else if` with `elif` for exactly the same behavior. Enter `.history` to review your code, then `.save shipping.znx` to write the program as UTF-8 without prompts, results or shell commands. Use `.clear` to reset the session and `.quit` or `.exit` to leave. Run the saved file with `zenox run shipping.znx`. For a single calculation, try `zenox run -e "print(std.math.sqrt(81))"`. The long option is `--eval`. Inline code follows the current project's vault rules.

### Cleanup in a script and in a function

```znx
defer print("closed")
def check():
    defer print("finished check")
    print("checking")
check()
defer print("saved")
```

```text
checking
finished check
saved
closed
```

A function drains its own cleanup stack on exit. Top-level `defer` waits for script exit. Each stack runs in reverse registration order, including during a handled Ctrl+C interruption. Cleanup retains the permissions under which it was registered.

Save new scripts and notebooks as UTF-8. The loaders also accept a UTF-8 BOM and fall back to Windows-1252 for legacy files. In the desktop Zenox Shell, use the pinned Run button or Ctrl+Enter. The output pane shows results and diagnostics. The Solo Mode badge reads Unlimited when no project limit applies.

## 23 • Formatting, operators and interactive sessions

For a list of measurements, `std.stats.std(values)` and `std.stats.stdev(values)` both return the population standard deviation. They divide the sum of squared deviations by the number of observations. A single observation has zero deviation. An empty list is an error.

```znx
readings = [2, 4, 4, 4, 5, 5, 7, 9]
print(std.stats.std(readings))
print(std.stats.std(values=readings) == std.stats.stdev(readings))
```

```text
2.0
True
```

When timing a loop, put `start = std.time.now_ms()` directly before it and `print(std.time.elapsed_ms(start))` after it. Keep printing outside the loop. Native Zenox resolves supported pure calls once per loop and tracks the same token and RAM limits as ordinary execution. Debugging and tracing use the regular interpreter.

Use `zenox run -e "print(6 * 7)"` or `zenox run --eval "print(6 * 7)"` for a one-line program. For a longer session, launch `zenox start`, enter a block with four spaces per level and submit a blank line or `.run`. Save the successful statements and definitions with `.save demo.znx`. Run `.budget` to see your limits. Solo sessions and notebook kernels default to `Tokens: Unlimited | RAM: Unlimited`. A project vault or explicit Solo settings take precedence.

Both `f"number:{name}"` and `f'sum={a + b}'` evaluate Zenox expressions. Use `{{` and `}}` for literal braces and `{value:.2f}` for two decimal places. Schema operators accept a matching record or a numeric right operand. Use `__div__` or its alias `__truediv__` for division. An empty HTN expansion such as `"pack": []` records a leaf action. Only a declared tool can execute it.

```znx
schema Money:
    amount: str
    def __mul__(self, units):
        price = std.decimal.new(self.amount)
        total = std.decimal.mul(price, units)
        return Money(std.decimal.to_str(total))
    def __truediv__(self, people):
        share = std.decimal.div(self.amount, people)
        return Money(std.decimal.to_str(share))
bill = Money("25.00") * 4
share = bill / 2
print(f"Each pays {std.decimal.new(share.amount):.2f}")
plan = std.plan.htn("deliver", {"deliver": ["pack", "ship"], "pack": [], "ship": []}, {})
print(f'Next: {plan.actions[0]}')
```

```text
Each pays 50.00
Next: pack
```

In a schema operator, bind local values and return one result. Keep the method deterministic. Use pure decimal or math operations and keep file, network and random operations outside. The right operand reaches the method unchanged. Choose a numeric field for floating-point arithmetic and decimal values for exact amounts. Division and multiplication can be chained.

Interpolation runs with the same permissions as the surrounding code. The supported formatting options include alignment, zero padding, integer bases and fixed decimal precision. Width is bounded at 4096 characters and precision at 100 decimal places. Try `f"{42:04d}"` for `0042`. Enter a block manually or paste it into the terminal. Use `.history` to check what you recorded, then replay the saved file with `zenox run demo.znx`.
