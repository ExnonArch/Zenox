# Security

Treat downloaded programs, notebooks, MCP servers and packages as untrusted. Inspect code before execution. Run trusted projects with a verified, narrowly scoped vault. Keep keys and tokens outside the project and never post them in issues.

For sensitive findings, use **Security → Report a vulnerability** when available or contact the repository owner privately through an established channel. If private reporting is unavailable, ask for a private contact channel without describing an exploit. Include affected versions, impact and the minimum safe reproduction. Use the vault issue form only for non-sensitive configuration questions.

Match release filenames and SHA3-256 digests against a trusted copy of the checksums. A checksum alone cannot authenticate its publisher. A browser client is user-controlled. Enforce access to sensitive resources on a trusted host.

## Updates and MCP

Use the suite's independent release verification key and signed inventory for upgrades. Keep signing keys outside checkouts. The one-line bootstrap relies on the trusted HTTPS origin and SHA3 checksums. MCP workers run under your account. Review the command and the served file before granting access. Keep bearer tokens and private issue reports out of shared logs.
