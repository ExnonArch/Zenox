# Zenox 0.6.2 for macOS Universal

## Quick install

Zenox is a language and desktop suite for building typed agents, local data tools and interactive notebooks. Start with the installer for your system or extract a portable ZIP and keep its folders together.

**Private access** · Sign in with `gh auth login` using a GitHub account that can read this repository. The first command in each section uses that session. The second command works when anonymous access is available. Review the [installation scripts](scripts/) before piping them to a shell. Each installer checks the release archive against SHA3-256.txt. Suite upgrades also authenticate the inventory with ML-DSA-65.

### macOS Universal

```sh
gh api -H "Accept: application/vnd.github.raw+json" repos/ExnonArch/Zenox/contents/scripts/get_zenox.sh | sh
```

<details><summary>One-line install for public access</summary>

```sh
curl -fsSL https://raw.githubusercontent.com/ExnonArch/Zenox/main/scripts/get_zenox.sh | sh
```
</details>

[zenox-0.6.2-macos-universal.pkg](https://github.com/ExnonArch/Zenox/releases/download/v0.6.2/zenox-0.6.2-macos-universal.pkg) · [zenox-macos-universal.tar.gz](https://github.com/ExnonArch/Zenox/releases/download/v0.6.2/zenox-macos-universal.tar.gz) · [zenox-macos-universal-portable.zip](https://github.com/ExnonArch/Zenox/releases/download/v0.6.2/zenox-macos-universal-portable.zip)

### Windows x64 · PowerShell

```powershell
(gh api -H "Accept: application/vnd.github.raw+json" repos/ExnonArch/Zenox/contents/scripts/get_zenox.ps1 | Out-String) | iex
```

<details><summary>One-line install for public access</summary>

```powershell
irm https://raw.githubusercontent.com/ExnonArch/Zenox/main/scripts/get_zenox.ps1 | iex
```
</details>

[zenox-setup-windows-x64.exe](https://github.com/ExnonArch/Zenox/releases/download/v0.6.2/zenox-setup-windows-x64.exe) · [zenox-windows-x64-portable.zip](https://github.com/ExnonArch/Zenox/releases/download/v0.6.2/zenox-windows-x64-portable.zip)

### Linux x64

```sh
gh api -H "Accept: application/vnd.github.raw+json" repos/ExnonArch/Zenox/contents/scripts/get_zenox.sh | sh
```

<details><summary>One-line install for public access</summary>

```sh
curl -fsSL https://raw.githubusercontent.com/ExnonArch/Zenox/main/scripts/get_zenox.sh | sh
```
</details>

[zenox_0.6.2_amd64.deb](https://github.com/ExnonArch/Zenox/releases/download/v0.6.2/zenox_0.6.2_amd64.deb) · [zenox-linux-x64.tar.gz](https://github.com/ExnonArch/Zenox/releases/download/v0.6.2/zenox-linux-x64.tar.gz) · [zenox-linux-x64-portable.zip](https://github.com/ExnonArch/Zenox/releases/download/v0.6.2/zenox-linux-x64-portable.zip)

[zenox-complete-bundle.zip](https://github.com/ExnonArch/Zenox/releases/download/v0.6.2/zenox-complete-bundle.zip) · [vscode-zenox-0.6.2.vsix](https://github.com/ExnonArch/Zenox/releases/download/v0.6.2/vscode-zenox-0.6.2.vsix) · [SHA3-256.txt](https://github.com/ExnonArch/Zenox/releases/download/v0.6.2/SHA3-256.txt)

The macOS application uses ad-hoc signing. The package is not Apple-notarized. Check the release digest and follow your organization's software policy. The ZIPs include an offline handbook and Playground. Use the extension bundled with your operating system.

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

The suite version is 0.6.2. The language engine reports 0.6.2. Review the installer before running it. While the repository is private, sign in with `gh auth login` and use the authenticated command for your platform. Anonymous downloads require a public release.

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

`zenox --version`, Zenox Shell and Studio use a daily background update check. Offline launches use the last available result. Set `ZENOX_NO_UPDATE_CHECK=1` to disable notifications. Run `zenox upgrade --check` to compare suite versions. Use `zenox upgrade` for the latest release or `zenox upgrade --version v0.6.2` to select a stable tag. For private downloads supply a read-only token through `ZENOX_GITHUB_TOKEN` on the trusted host. Never put it in a script or manifest. Close other Zenox processes first. System packages need administrator rights.

Suite updates authenticate SHA3-256.txt using its ML-DSA-65 signature in SHA3-256.sig before applying a newer version. To verify an offline release, put the inventory, signature and platform asset together and run `zenox upgrade --version v0.6.2 --release-dir DIR --check`. This checks the bytes even for the installed version. A same-version refresh uses the installer. The separate `--manifest-url` option retains the single-binary signed update format.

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

## Numeric and CLI updates in 0.6.2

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

`zenox --version` reports `Zenox 0.6.2`. Stage-2 reports `Zenox 0.6.2`. MCP advertises version 0.6.2. Use `zenox upgrade --check --release-dir DIR` to select the highest stable installer version locally and verify its signed inventory and platform checksum. Without a token the private channel message describes the local version only. Set `ZENOX_GITHUB_TOKEN` for an authenticated online check.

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

## Zenox 0.6.2

Run `zenox --version` for the clean Zenox 0.6.2 banner. With no active project vault, the terminal and desktop shell start with unlimited tokens and RAM. Parent vaults, explicit budgets and operating system limits still apply. Windows UTF-8 manifests may begin with a BOM. Local MCP workers can print a startup notice before their first JSON response.

Open [verified examples and the module index](docs/ZENOX_COMPLETE_GUIDE.md) at sections 24–26. Follow the ID alias through a schema, compare named and quoted goals, then try flat and alternative std.plan.htn delivery plans. The examples cover std.fixed.new with both scales, std.prob.normal, std.neuro.lif_step, std.bio.gc_content and std.spatial.distance_3d. [Certification checks](docs/CERTIFICATION.md) distinguish a local Debian guest from the separate Mac runner.

## Local tools in 0.6.2

**Check the installation.** Run `zenox doctor` from the project you want to inspect. It checks PATH, all six launchers, the Stage-2 host and its SHA3-256 payload, the handbook, the offline Playground, the active vault and its dependencies, the default HTTPS browser, editor associations and the GitHub release channel. It never starts the inspected compiler or opens a URL in a browser.

Use `zenox doctor --offline` to skip GitHub. Use `zenox doctor --offline --json` in CI and inspect `healthy` and the individual `checks`. A missing component, damaged compiler or invalid signature exits with status 1. A PATH conflict, missing optional association, unsigned local vault or inaccessible channel gives a warning. Solo mode skips vault validation. Use `--manifest FILE --trusted-key FILE` to pin the expected owner. For release authenticity, verify the signed inventory with `zenox upgrade --check --release-dir DIR`.

**Check an invoice.** `std.decimal.new("12.50") * 4 + std.decimal.new("18.25") * 2 == std.decimal.new("86.50")` evaluates to `True`. The operators `+`, `-`, `*`, `/` and numeric comparisons accept a decimal or an integer on either side. Construct decimal amounts from strings. A schema can implement `__add__`, `__sub__`, `__mul__`, `__div__` (or `__truediv__`) and `__eq__`. Use local bindings and deterministic `std.math` or `std.decimal` calls. File reads, network calls and random draws are rejected.


Use `zenox run -e "print(std.stats.std([1,3]))"` or `zenox run --eval "print(std.stats.stdev([1,3]))"` to print 1.0. Both flags accept a single quoted program. Put program arguments after `--`.

For a local stdio tool, `zenox run client.znx --allow-unsigned-vault` forwards the development option to a listed Zenox MCP server. Relative server files resolve from the project root. HTTP and other executables receive no extra option. The verifier still checks signatures, trust pins, and the intersection of requested and allowed MCP servers. The editor and LSP recognize `znx.mcp.connect` and `znx.tee.status`, `attest`, `seal`, and `unseal`.

## Formatting, operators and interactive sessions

Use `std.stats.std(values)` or `std.stats.stdev(values)` for population standard deviation. For example, `std.stats.std([2, 4, 4, 4, 5, 5, 7, 9])` returns `2.0`. Both names accept the same arguments in the native CLI, Python and the offline Playground.

Use `zenox run -e "print(6 * 7)"` or `zenox run --eval "print(6 * 7)"` for a one-line program. For a longer session, launch `zenox start`, enter a block with four spaces per level and submit a blank line or `.run`. Save the successful statements and definitions with `.save demo.znx`. Run `.budget` to see your limits. Solo sessions and notebook kernels default to `Tokens: Unlimited | RAM: Unlimited`. A project vault or explicit Solo settings take precedence.

Both `f"number:{name}"` and `f'sum={a + b}'` evaluate Zenox expressions. Use `{{` and `}}` for literal braces and `{value:.2f}` for two decimal places. Schema operators accept a matching record or a numeric right operand. Use `__div__` or its alias `__truediv__` for division. An empty HTN expansion such as `"pack": []` records a leaf action. Only a declared tool can execute it.
