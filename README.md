# Zenox 0.3.0 for macOS Universal

## Quick install

Zenox is a language and desktop suite for building typed agents, local data tools and interactive notebooks. Start with the installer for your system or extract a portable ZIP and keep its folders together.

**Private access** · Sign in with `gh auth login` using a GitHub account that can read this repository. The first command in each section uses that session. The second command works when anonymous access is available. Review the [installation scripts](scripts/) before piping them to a shell. Each script checks the downloaded file against a pinned SHA-256 digest.

### macOS Universal

```sh
gh api -H "Accept: application/vnd.github.raw+json" repos/ExnonArch/Zenox/contents/scripts/get_zenox.sh | sh
```

<details><summary>One-line install for public access</summary>

```sh
curl -fsSL https://raw.githubusercontent.com/ExnonArch/Zenox/main/scripts/get_zenox.sh | sh
```
</details>

[zenox-0.3.0-macos-universal.pkg](https://github.com/ExnonArch/Zenox/releases/download/v0.3.0/zenox-0.3.0-macos-universal.pkg) · [zenox-macos-universal.tar.gz](https://github.com/ExnonArch/Zenox/releases/download/v0.3.0/zenox-macos-universal.tar.gz) · [zenox-macos-universal-portable.zip](https://github.com/ExnonArch/Zenox/releases/download/v0.3.0/zenox-macos-universal-portable.zip)

### Windows x64 · PowerShell

```powershell
(gh api -H "Accept: application/vnd.github.raw+json" repos/ExnonArch/Zenox/contents/scripts/get_zenox.ps1 | Out-String) | iex
```

<details><summary>One-line install for public access</summary>

```powershell
irm https://raw.githubusercontent.com/ExnonArch/Zenox/main/scripts/get_zenox.ps1 | iex
```
</details>

[zenox-setup-windows-x64.exe](https://github.com/ExnonArch/Zenox/releases/download/v0.3.0/zenox-setup-windows-x64.exe) · [zenox-windows-x64-portable.zip](https://github.com/ExnonArch/Zenox/releases/download/v0.3.0/zenox-windows-x64-portable.zip)

### Linux x64

```sh
gh api -H "Accept: application/vnd.github.raw+json" repos/ExnonArch/Zenox/contents/scripts/get_zenox.sh | sh
```

<details><summary>One-line install for public access</summary>

```sh
curl -fsSL https://raw.githubusercontent.com/ExnonArch/Zenox/main/scripts/get_zenox.sh | sh
```
</details>

[zenox_0.3.0_amd64.deb](https://github.com/ExnonArch/Zenox/releases/download/v0.3.0/zenox_0.3.0_amd64.deb) · [zenox-linux-x64.tar.gz](https://github.com/ExnonArch/Zenox/releases/download/v0.3.0/zenox-linux-x64.tar.gz) · [zenox-linux-x64-portable.zip](https://github.com/ExnonArch/Zenox/releases/download/v0.3.0/zenox-linux-x64-portable.zip)

[zenox-complete-bundle.zip](https://github.com/ExnonArch/Zenox/releases/download/v0.3.0/zenox-complete-bundle.zip) · [vscode-zenox-0.3.0.vsix](https://github.com/ExnonArch/Zenox/releases/download/v0.3.0/vscode-zenox-0.3.0.vsix) · [SHA3-256.txt](https://github.com/ExnonArch/Zenox/releases/download/v0.3.0/SHA3-256.txt)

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
