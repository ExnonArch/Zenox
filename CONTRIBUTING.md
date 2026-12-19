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

Open a package submission with a lowercase module name. Put the library in `packages/<name>/lib.znx` with a license, usage examples and tests. Include `import <name>` and `from <name> import <function>` examples. Explain how an offline user can reproduce the results.

Start with no filesystem, shell or network access. Declare the narrowest capability requirements and test denial in a caller with fewer privileges. A package may narrow its caller's authority. It cannot extend it. Never put `gain_access` in a library. Test `zenox publish` and `zenox pkg install` in disposable workspaces with separate signing and verification material. Share the public fingerprint through a trusted channel. Never commit keys, credentials or signed user manifests. The three bundled modules are reviewed separately from external signed archives.
