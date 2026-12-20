# Reporting issues and contributing libraries

ExnonArch/Zenox is the official read-only distribution and core release repository. Only the owner publishes changes to ExnonArch/Zenox/packages/. Report bugs through Issues. For community libraries, open a pull request in ExnonArch/zenox-packages/libraries/ with a separate directory for each library.

[Report a reproducible bug](https://github.com/ExnonArch/Zenox/issues/new/choose) with the version, operating system, minimal example, expected result and observed result. Redact credentials and personal data. Report vulnerabilities privately as described in [SECURITY.md](SECURITY.md).

Open library submissions and PRs in [ExnonArch/zenox-packages](https://github.com/ExnonArch/zenox-packages). The core team maintains the official collection in ExnonArch/Zenox. Run `zenox pkg init name`, edit `lib.znx` and `zenox-pkg.toml`, then run `zenox pkg publish name --key /private/path/vault_owner.sk`. Keep signing keys outside the project. Submit only the package under `libraries/name/`, including its license, examples, capability list and offline tests. Include a denial test and verify the public fingerprint. See the handbook for Git installs and pinning.
