# Zenox 1.6.3

Zenox is a language and desktop suite for typed agents, local data tools and interactive notebooks.

See the [1.6.3 benchmark results](https://github.com/ExnonArch/Zenox/blob/main/docs/benchmark-1000-v1.6.3.md) for individual timings and workloads above the 3× Rust target.

## Quick install

Sign in to GitHub with an account that has access to this private repository. Click your installer to download it directly. No terminal is required.

| System | Install Zenox | Portable ZIP |
| --- | --- | --- |
| Windows x64 | [Windows setup (.exe)](https://github.com/ExnonArch/Zenox/releases/download/v1.6.3/zenox-setup-windows-x64.exe) | [Windows ZIP](https://github.com/ExnonArch/Zenox/releases/download/v1.6.3/zenox-windows-x64-portable.zip) |
| Linux x64 | [Debian / Ubuntu / Kali (.deb)](https://github.com/ExnonArch/Zenox/releases/download/v1.6.3/zenox_1.6.3_amd64.deb) · [Other Linux (.tar.gz)](https://github.com/ExnonArch/Zenox/releases/download/v1.6.3/zenox-linux-x64.tar.gz) | [Linux ZIP](https://github.com/ExnonArch/Zenox/releases/download/v1.6.3/zenox-linux-x64-portable.zip) |
| macOS · Apple Silicon and Intel | [Mac installer (.pkg)](https://github.com/ExnonArch/Zenox/releases/download/v1.6.3/zenox-1.6.3-macos-universal.pkg) · [Mac archive (.tar.gz)](https://github.com/ExnonArch/Zenox/releases/download/v1.6.3/zenox-macos-universal.tar.gz) | [Mac ZIP](https://github.com/ExnonArch/Zenox/releases/download/v1.6.3/zenox-macos-universal-portable.zip) |

[All platforms](https://github.com/ExnonArch/Zenox/releases/download/v1.6.3/zenox-complete-bundle.zip) · [Windows CLI](https://github.com/ExnonArch/Zenox/releases/download/v1.6.3/zenox-native-windows-x86_64.zip) · [VS Code extension](https://github.com/ExnonArch/Zenox/releases/download/v1.6.3/vscode-zenox-1.6.3.vsix) · [SHA3-256 checksums](https://github.com/ExnonArch/Zenox/releases/download/v1.6.3/SHA3-256.txt) · [Signature](https://github.com/ExnonArch/Zenox/releases/download/v1.6.3/SHA3-256.sig)

The macOS app uses ad-hoc signing. Apple has not notarized the package. Check the release digest and follow your organization's software policy.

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

## Download from a terminal

Sign in once with `gh auth login` using the free [GitHub CLI](https://cli.github.com/). Copy **one** command below. It saves the latest release for your system in the current folder. Open the downloaded installer or [install directly from the terminal](#install-update-and-remove-the-desktop-suite).

**Windows x64**

```powershell
gh release download -R ExnonArch/Zenox -p "*.exe"
```

**Debian, Ubuntu or Kali x64**

```sh
gh release download -R ExnonArch/Zenox -p "*.deb"
```

**Other Linux x64**

```sh
gh release download -R ExnonArch/Zenox -p "*linux*.tar.gz"
```

**macOS**

```sh
gh release download -R ExnonArch/Zenox -p "*.pkg"
```

## Your first Zenox program

Open **Zenox Studio**, paste the following program and press **F6**. Alternatively, save it as `first.znx` and run `zenox run first.znx`.

```znx
@require(net=false, fs="none", shell=false)
prices = [12, 18, 9]
print("Total", sum(prices))
```

The program prints

```text
Total 39
```

The first line removes access to the network, project files and shell. Numbers and list operations still work. The [examples](examples/) include a deliberately unsigned, restrictive development policy. Use your own signing keys for trusted projects and keep those keys outside version control.

## When Zenox saves work

| Your workflow | What Zenox provides | Trade-off |
| --- | --- | --- |
| Python scripts for model output | A typed agent can validate and retry a response in its declaration. | Python offers a larger range of machine-learning libraries. |
| Rust command-line tools | Short scripts can use native tensor and data kernels without writing a separate host. | Rust offers finer control over allocation and execution. |
| C++ inference and retrieval | SQLite, local retrieval, budgets and provenance share a runtime. | Hand-tuned C++ can win on latency-sensitive kernels. |
| JavaScript notebooks | The offline Playground and desktop tools share Zenox syntax and capability declarations. | Browser APIs still have cross-origin and storage restrictions. |

These are workflow advantages. Compare speed on your data with `std.time.elapsed_ms()` for time since startup or `std.time.elapsed_ms(start_ms)` for one section. Zenox makes no universal throughput claim.

## Keep learning

- Open **Zenox Docs** and start with [Lesson 0 in the handbook](docs/ZENOX_COMPLETE_GUIDE.md). Open [the HTML edition](docs/ZENOX_COMPLETE_GUIDE.html) locally for the searchable guide.
- Open [training.znxnb](examples/training.znxnb) in **Zenox Notebooks** or VS Code. The kernel can run the setup cells when you start with the final cell.
- Download the [Playground](playground/) and open `index.html`. Virtual files and simulated shell commands stay inside the browser demo. A local browser owner can modify local assets. Verify signatures and enforce policy at a trusted boundary for real services.
- Read the [ecosystem reference](docs/ECOSYSTEM.md), [AI index](llms.txt), [contributing guide](CONTRIBUTING.md) and [security policy](SECURITY.md).

Zenox software is licensed under [Apache 2.0](LICENSE-APACHE). The sample programs are also available under [MIT](LICENSE-MIT). Third-party components retain their respective licenses.

## Install, update and remove the desktop suite

For automatic installation, run `gh auth login` once, then use the command for your platform. Review the [installer scripts](scripts/) before running them. Each checks the archive against `SHA3-256.txt`. Linux and macOS need OpenSSL with SHA3 or Python 3. Suite upgrades also verify the inventory with ML-DSA-65.

**Windows x64** in PowerShell

```powershell
(gh api -H "Accept: application/vnd.github.raw+json" repos/ExnonArch/Zenox/contents/scripts/get_zenox.ps1 | Out-String) | iex
```

**Linux x64 and macOS** in a shell

```sh
gh api -H 'Accept: application/vnd.github.raw+json' repos/ExnonArch/Zenox/contents/scripts/get_zenox.sh | sh
```

Restart your shell after installation. For a portable setup, extract the ZIP and keep its folders together.

Keep code, notebooks, databases and owner keys in project folders or `~/.zenox/data/`. The installation directory holds the binaries, desktop suite, Playground and handbook. Choose one installation method per machine.

| Installation | Upgrade | Clean removal |
| --- | --- | --- |
| Windows setup | Run the wizard again. It uses the registered location. | Settings → Apps → Installed apps → Zenox → Uninstall. Use the original account and elevation. |
| Linux or macOS archive | Run the installer again using the same account. | Run `~/.local/bin/zenox-uninstall`. |
| Debian package | Install the next .deb with apt or dpkg. | Run `sudo apt remove zenox`. |
| macOS package | Install the next .pkg. The receipt is `dev.zenox.pkg.suite`. | Run `sudo /usr/local/bin/zenox-uninstall`. |

`zenox --version`, Zenox Shell and Studio use a daily background update check. Offline launches use the last available result. Set `ZENOX_NO_UPDATE_CHECK=1` to disable notifications. Run `zenox upgrade --check` to compare suite versions. Use `zenox upgrade` for the latest release or `zenox upgrade --version v1.6.3` to select a stable tag. For private downloads supply a read-only token through `ZENOX_GITHUB_TOKEN` on the trusted host. Never put it in a script or manifest. Close other Zenox processes first. System packages need administrator rights.

Suite updates authenticate SHA3-256.txt using its ML-DSA-65 signature in SHA3-256.sig before applying a newer version. To verify an offline release, put the inventory, signature and platform asset together and run `zenox upgrade --version v1.6.3 --release-dir DIR --check`. This checks the bytes even for the installed version. A same-version refresh uses the installer. The separate `--manifest-url` option retains the single-binary signed update format.

## Connect a tool or notebook

Save the following as `math.znx`. Start the server with `zenox mcp serve math.znx`. Only JSON-RPC messages travel over standard input and output. The server publishes declared tools and skips unrelated top-level actions.

```znx
tool total(a: int, b: int) -> int:
    return a + b
```

For HTTP use `zenox mcp serve math.znx --transport http --port 8765`. The loopback endpoint is `http://127.0.0.1:8765/mcp`. Use a fresh bearer token for the session. For a native client configure matching host variables `ZENOX_MCP_URL` and `ZENOX_MCP_TOKEN`. The server prints a temporary token to stderr when none is configured. Keep it private. Cross-origin browser requests are refused.

For stdio, declare a trusted binding in the client project's leakage.fing. Use absolute paths for the worker and tool file. A worker runs as a separate host process and must be trusted. Review its own vault too.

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

## Report a problem privately

Run `zenox report app.znx "Unexpected type error" --out issue.json` to inspect code without executing it. The local report uses a redacted statement, diagnostic category, location and version information. Keep names and secrets out of the description. Read the file before sharing it. Add `--open` to prepare a GitHub draft. You decide whether to send it.

After an internal compiler panic, use `zenox bug` to inspect the local crash report and `zenox bug --open` to open a draft. Report vulnerabilities privately. Error counting is off by default. Use `zenox telemetry on`, `zenox telemetry status` and `zenox telemetry off`. Counts stay in `~/.zenox/data/error-counts.json`.

## Numeric and CLI updates in 1.6.3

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

## Try a program before you create a file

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

Top-level `defer` runs at script exit. Function-scoped `defer` runs on function exit. Each scope runs cleanups last-in, first-out, including on a cooperative Ctrl+C interrupt. Scripts and notebooks accept UTF-8, UTF-8 BOM and Windows-1252.

## Zenox 1.6.3

Run `zenox --version` for the clean Zenox 1.6.3 banner. The terminal (`zenox start`), Zenox Shell and notebook kernel show `Tokens: Unlimited | RAM: Unlimited` by default, including in local workspaces with only file or network rules. Each explicit budget still applies independently. Signed vault ceilings, project permissions and operating system limits remain in force. Windows UTF-8 manifests may begin with a BOM. Local MCP workers can print a startup notice before their first JSON response.

Open [verified examples and the module index](docs/ZENOX_COMPLETE_GUIDE.md) at sections 24–26. Follow the ID alias through a schema, compare named and quoted goals, then try flat and alternative std.plan.htn delivery plans. The examples cover std.fixed.new with both scales, std.prob.normal, std.neuro.lif_step, std.bio.gc_content and std.spatial.distance_3d. [Certification checks](docs/CERTIFICATION.md) distinguish a local Debian guest from the separate Mac runner.

## Local tools in 1.6.3

**Check the installation.** Run `zenox doctor` from the project you want to inspect. It checks PATH, all six launchers, the Stage-2 host and its SHA3-256 payload, the handbook, the offline Playground, the active vault and its dependencies, the default HTTPS browser, editor associations and the GitHub release channel. It never starts the inspected compiler or opens a URL in a browser.

Use `zenox doctor --offline` to skip GitHub. Use `zenox doctor --offline --json` in CI and inspect `healthy` and the individual `checks`. A missing component, damaged compiler or invalid signature exits with status 1. A PATH conflict, missing optional association, unsigned local vault or inaccessible channel gives a warning. Solo mode skips vault validation. Use `--manifest FILE --trusted-key FILE` to pin the expected owner. For release authenticity, verify the signed inventory with `zenox upgrade --check --release-dir DIR`.

**Check an invoice.** `std.decimal.new("12.50") * 4 + std.decimal.new("18.25") * 2 == std.decimal.new("86.50")` evaluates to `True`. The operators `+`, `-`, `*`, `/` and numeric comparisons accept a decimal or an integer on either side. Construct decimal amounts from strings. A schema can implement `__add__`, `__sub__`, `__mul__`, `__div__` (or `__truediv__`) and `__eq__`. Use local bindings and deterministic `std.math` or `std.decimal` calls. File reads, network calls and random draws are rejected.


Use `zenox run -e "print(std.stats.std([1,3]))"` or `zenox run --eval "print(std.stats.stdev([1,3]))"` to print 1.0. Both flags accept a single quoted program. Put program arguments after `--`.

For a local stdio tool, `zenox run client.znx --allow-unsigned-vault` forwards the development option to a listed Zenox MCP server. Relative server files resolve from the project root. HTTP and other executables receive no extra option. The verifier still checks signatures, trust pins, and the intersection of requested and allowed MCP servers. The editor and LSP recognize `znx.mcp.connect` and `znx.tee.status`, `attest`, `seal`, and `unseal`.

## Formatting, operators and interactive sessions

Use `std.stats.std(values)` or `std.stats.stdev(values)` for population standard deviation. For example, `std.stats.std([2, 4, 4, 4, 5, 5, 7, 9])` returns `2.0`. Both names accept the same arguments in the native CLI, Python and the offline Playground.

Use `zenox run -e "print(6 * 7)"` or `zenox run --eval "print(6 * 7)"` for a one-line program. For a longer session, launch `zenox start`, enter a block with four spaces per level and submit a blank line or `.run`. Save the successful statements and definitions with `.save demo.znx`. Run `.budget` to see your limits. Solo sessions and notebook kernels default to `Tokens: Unlimited | RAM: Unlimited`. A project vault or explicit Solo settings take precedence.

Both `f"number:{name}"` and `f'sum={a + b}'` evaluate Zenox expressions. Use `{{` and `}}` for literal braces and `{value:.2f}` for two decimal places. Schema operators accept a matching record or a numeric right operand. Use `__div__` or its alias `__truediv__` for division. An empty HTN expansion such as `"pack": []` records a leaf action. Only a declared tool can execute it.

## Why Use Zenox? (6 Reproducible Proofs)

Use the [current proof folder](https://github.com/ExnonArch/Zenox/tree/main/proofs/) including its signed `leakage.fing`. The original 1.6.3 downloads predate proof 6. Start in the directory containing `proofs/`. In a Unix installation look under `share/zenox`. On Windows use the installation directory. Copy the folder into a new project to experiment without changing installed files.

```console
zenox --version
zenox run -e "print(6 * 7)"
zenox run proofs/run_all_proofs.znx
```

Expect `Zenox 1.6.3`, then `42`. The combined runner checks each answer and stops on a failed assertion. These are reproducible examples, not performance guarantees or independent security certification.

| Run a file under `proofs/` | What it checks | Expected line |
|---|---|---|
| [`01_zero_trust_sandbox.znx`](https://github.com/ExnonArch/Zenox/blob/main/proofs/01_zero_trust_sandbox.znx) | Four denied operations under narrowed permissions, checked without performing them | `PASS sandbox 4/4` |
| [`02_rust_speed_benchmark.znx`](https://github.com/ExnonArch/Zenox/blob/main/proofs/02_rust_speed_benchmark.znx) | Recursive fast doubling at 24 and a prime count through 1,000,000  | `PASS results 46368 78498` |
| [`03_exact_finance_decimal.znx`](https://github.com/ExnonArch/Zenox/blob/main/proofs/03_exact_finance_decimal.znx) | Exact decimal arithmetic and comparison | `PASS decimal 0.30` |
| [`04_auditable_ai_provenance.znx`](https://github.com/ExnonArch/Zenox/blob/main/proofs/04_auditable_ai_provenance.znx) | Tracing, temporal checks and answer grounding | `PASS provenance LTL grounding` |
| [`05_local_sqlite_rag_mcp.znx`](https://github.com/ExnonArch/Zenox/blob/main/proofs/05_local_sqlite_rag_mcp.znx) | A callable tool backed by an in-memory store and document search | `PASS Delivery takes two days.` |
| [`06_sandboxed_pyimport.znx`](https://github.com/ExnonArch/Zenox/blob/main/proofs/06_sandboxed_pyimport.znx) | Allow math and JSON, reject os and subprocess | `PASS math json native 10 denied 2` |

### Counting primes through 1,000,000

**60 ms in Zenox · 2,014.1 ms in CPython · 33.6× on this workload**

| 14 runs on Windows 11 x64, Intel Core i7-1355U | Median | Range |
|---|---:|---:|
| Zenox native CLI, optimized development build | 60 ms | 56–83 ms |
| CPython 3.14.6 | 2,014.1 ms | 1,995.0–2,080.1 ms |

Both loops counted **78,498 primes** on every run. The speedup compares the two medians. Zenox calls its native `std.numtheory.is_prime` helper. CPython runs the equivalent loop in pure Python. Both test the same odd candidates and try odd divisors until the first factor or the square-root limit. The timings exclude startup. These results apply to trial division. A sieve uses a different algorithm.

```sh
zenox run proofs/02_rust_speed_benchmark.znx
```

Timings vary with the build and machine. The command also runs the Python reference, so the complete command takes longer than the Zenox loop.

The tiny Fibonacci check may round to zero. Only run reviewed files in this signed folder. The benchmark permits Python timeit, which executes the fixed Python source supplied by the benchmark. Proof 6 requests only math and json. To expose proof 5 to a local MCP client, start `zenox mcp serve proofs/05_local_sqlite_rag_mcp.znx` and call `lookup` with `{"question":"delivery"}`.

## New in Zenox 1.6.3

Check a state machine and its invariants before running it. Use a policy to explain a decision, require signed approval for settlement and reconcile postings in integer minor units. Run `zenox explain trade.znx` to review an agreement without executing it.

```znx
machine Order:
    states: [Pending, Paid]
    initial: Pending
    transition Pending -> Paid:
order = Order()
order.transition("Paid")
print(order.state)
```

```output
Paid
```

[Handbook sections 29–31](docs/ZENOX_COMPLETE_GUIDE.md#29--zenox-112-at-work) include runnable examples for masking, workflow events, bounded retries, arenas, streams, edge simulation, quorum approval, contracts, proof checks, replicated data, encryption, journal integrity, geofencing, control, forecasting and signal analysis. The new cryptographic integrations have no independent Zenox certification.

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

See sections 27 through 32 of the [handbook](docs/ZENOX_COMPLETE_GUIDE.md) for the language examples, authenticated calls, mobile builds and governance workflows.

## Zenox 1.6.3 examples

Write a transition with an optional hook, return a custom decision from a policy or keep a scalar computed inside `arena:`. Use `items.append(x)` on a list, `public_key` and `secret_key` for the `pk` and `sk` aliases, and `book.post_decimal` for exact payments in major units.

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

See section 33 of the [handbook](docs/ZENOX_COMPLETE_GUIDE.md) for all six examples.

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
