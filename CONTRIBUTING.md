# Contributing

We welcome corrections to the handbook, small runnable examples and reproducible problem reports.

1. Check your program with `zenox check` and run it in a fresh folder.
2. Include the smallest input, exact expected output, actual output, version and platform.
3. Use sample data and remove local paths, account names, tokens and signing material.
4. Submit a focused pull request against `main`. Check that the example also runs offline when it claims offline support.

Use the [security policy](SECURITY.md) for sensitive findings. Avoid attaching executable files or private project archives to issues.

## Reproductions

Use `zenox report FILE` and review the local JSON before attaching it. Remove anything identifying. For the community showcase, include a deterministic example with expected output and no ambient permissions. Run the tests before submitting. Report security issues through the private process in SECURITY.md.

## Contribute a Zenox library

Open library submissions and PRs in [ExnonArch/zenox-packages](https://github.com/ExnonArch/zenox-packages). The core team maintains the official collection in ExnonArch/Zenox. Run `zenox pkg init name`, edit `lib.znx` and `zenox-pkg.toml`, then run `zenox pkg publish name --key /private/path/vault_owner.sk`. Keep signing keys outside the project. Submit only the package under `packages/name/`, including its license, examples, capability list and offline tests. Include a denial test and verify the public fingerprint. See the handbook for Git installs and pinning.
