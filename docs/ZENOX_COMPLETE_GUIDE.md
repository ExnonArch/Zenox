# Zenox | From first expression to a signed application

Desktop Suite 1.6.3 · Zenox language v6 · Core 1.6.3 · VS Code extension 1.6.3

Start by predicting the output of each example. Change one input, run it again, then explain the change with a test or a trace. The examples below show the exact program output inside the CLI dividers.

## Run your first workflow

Try [two local applications](https://github.com/ExnonArch/Zenox/tree/main/software/). Zenox Guard checks project signatures and package hashes. TradeLedger records stock movements and settlements in SQLite. Follow the [four-package setup](https://github.com/ExnonArch/Zenox/blob/main/software/README.md), then try the [combined exercises](https://github.com/ExnonArch/Zenox/tree/main/learning/08_real_world_patterns/).

Try [362 short lessons](https://github.com/ExnonArch/Zenox/tree/main/learning/) or [eight flagship applications](https://github.com/ExnonArch/Zenox/tree/main/examples/flagships/). From the folder containing both directories, run `zenox run learning/01_basics/01_ticket.znx` to calculate a train fare, then `zenox run examples/flagships/verify_all_flagships.znx` to exercise the signed examples. Each program includes its expected output.

## 10-second MCP setup for Claude Desktop, Cursor or VS Code

With Zenox on PATH, copy the relevant block. Replace `/ABSOLUTE/PATH` with the folder containing `learning`, for example `C:/work/Zenox` on Windows. Keep the neighbouring signed vault. Merge the `zenox` entry if you already have other servers. The editor starts the process for you.

**Claude Desktop or Cursor** — use the local MCP settings in `claude_desktop_config.json` or your project's `.cursor/mcp.json`.

~~~json
{
  "mcpServers": {
    "zenox": {
      "command": "zenox",
      "args": ["mcp","serve","/ABSOLUTE/PATH/learning/06_ai_agents_and_mcp/01_tools.znx","--transport","stdio"]
    }
  }
}
~~~

**VS Code** — save this as `.vscode/mcp.json`.

~~~json
{
  "servers": {
    "zenox": {
      "type": "stdio",
      "command": "zenox",
      "args": ["mcp","serve","/ABSOLUTE/PATH/learning/06_ai_agents_and_mcp/01_tools.znx","--transport","stdio"]
    }
  }
}
~~~

Review the command, reload the client and start or approve the server. Ask it to call `cartons` with `units=59` and `capacity=5`. Expect **12**. To check the tool without an editor, run `zenox run learning/06_ai_agents_and_mcp/02_client.znx` from the project root. It prints `cartons 12`. If the editor cannot find Zenox, set `command` to the full executable path.

[Local MCP setup](https://modelcontextprotocol.io/docs/develop/connect-local-servers) · [VS Code MCP settings](https://code.visualstudio.com/docs/agent-customization/mcp-servers)

## One task, four approaches

For a receipt, add 0.10 and 0.20 exactly. In each version the check must pass before the receipt is released.

| Task | Zenox 1.6.3 | Python / Node.js | C | Nim |
| --- | --- | --- | --- | --- |
| Limit a tool to local data | Narrow the signed vault with `@require(net=false)` | Isolate the process or configure runtime permissions | Apply an OS sandbox or broker | Restrict the host process or use a broker |
| Keep a credential out of output | `@secret` plus a checked redactor | Use a wrapper, logging filter or static analysis | Track buffers and audit output functions | Use distinct types and output hooks |
| Add exact amounts | Decimal operators and currency checks | Python Decimal or JS BigInt minor units | Checked integer minor units | Checked integer minor units or a decimal library |
| Check a < 1 ms target | Run the [timing proof](https://github.com/ExnonArch/Zenox/blob/main/proofs/02_rust_speed_benchmark.znx) | Time the same algorithm after warmup | Time an optimized build | Time a release build |
| Review the same source across machines | The examples use one indented call style and a packaged CLI | Agree on interpreter versions, packages and formatters | Pin the compiler, flags and platform headers | Agree on call syntax and pin the backend toolchain |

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

The suite version is 1.6.3. The language engine reports 1.6.3. Review the installer before running it. While the repository is private, sign in with `gh auth login` and use the authenticated command for your platform. Anonymous downloads require a public release.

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

`zenox --version`, Zenox Shell and Studio use a daily background update check. Offline launches use the last available result. Set `ZENOX_NO_UPDATE_CHECK=1` to disable notifications. Run `zenox upgrade --check` to compare suite versions. Use `zenox upgrade` for the latest release or `zenox upgrade --version v1.6.3` to select a stable tag. For private downloads supply a read-only token through `ZENOX_GITHUB_TOKEN` on the trusted host. Never put it in a script or manifest. Close other Zenox processes first. System packages need administrator rights.

Suite updates authenticate SHA3-256.txt using its ML-DSA-65 signature in SHA3-256.sig before applying a newer version. To verify an offline release, put the inventory, signature and platform asset together and run `zenox upgrade --version v1.6.3 --release-dir DIR --check`. This checks the bytes even for the installed version. A same-version refresh uses the installer. The separate `--manifest-url` option retains the single-binary signed update format.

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

## 21 • Exact amounts and everyday helpers in 1.6.3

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

`zenox --version` reports `Zenox 1.6.3`. Stage-2 reports `Zenox 1.6.3`. MCP advertises version 1.6.3. Use `zenox upgrade --check --release-dir DIR` to select the highest stable installer version locally and verify its signed inventory and platform checksum. Without a token the private channel message describes the local version only. Set `ZENOX_GITHUB_TOKEN` for an authenticated online check.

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
