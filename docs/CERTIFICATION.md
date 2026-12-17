# Zenox enterprise evidence and certification reference

This guide shows how to collect evidence from one Zenox project. A report describes an observed configuration and local run history. It does not certify an organization, establish the effectiveness of controls over time, or determine whether a model is safe.

## Lesson 0 — Decide what evidence to collect

Start with a single known input and an expected result. In the [complete guide](ZENOX_COMPLETE_GUIDE.md), follow an invoice through `std.decimal` and verify the rounded total. For a `znx.rag` answer, retain the approved document identifiers separately from the text. For `std.tensor.train_step`, preserve the dataset version, random seed and loss history. For a `swarm`, review the voting threshold and record who approves the action. For each `.znxpkg`, retain the publisher pin alongside the authorized capability bounds. An event log alone cannot demonstrate that these decisions were correct.

## 1. Prepare a test project

Use a new directory for this tutorial. Leave existing signed manifests unchanged. Run `zenox vault keygen` and edit the local `leakage.fing` before signing. This minimal example disables user filesystem access, networking and shell execution.

```toml
[vault]
allow_tee = true
allow_fs = "none"
allow_net = false
allow_shell = false
```

Run `zenox vault sign` and `zenox vault verify --trusted-key vault_owner.pk`. For an independent review, obtain the trusted owner public key through a separate authenticated process. Keep `vault_owner.sk` private.

Save this program as `example.znx`.

```znx
@require(tee=True, fs="none", net=False, shell=False)
print(znx.tee.status().mode)
trace:
    sealed = znx.tee.seal({"invoice": 17, "approved": True})
    invoice = znx.tee.unseal(sealed)
    evidence = why(invoice)
    print(invoice.approved)
```

The program prints `software` and `True`. The native runtime requires an explicit `@require(tee=True)` and `[vault].allow_tee = true`. Solo Mode, `gain_access` and a `restrict` block cannot substitute for these grants. A child scope can revoke access with `with restrict(tee=False):`. A Python CLI run with TEE enabled uses the native host to keep key handling in one implementation.

## 2. Understand the software trust boundary

The built-in provider runs on the host CPU and reports `hardware_backed=false`. It offers no CPU enclave, measured boot, remote hardware trust chain, or protection from a compromised OS, an administrator, or code with access to the same account. A verifier requiring hardware evidence must reject these quotes. Treat a grant as permission to use that vault's software cryptographic identity. Review all allowed code, including imports and subprocess bridges, before granting access.

* `znx.tee.status()` reports the provider, algorithms, signed status and policy fingerprint.
* `znx.tee.seal(value)` authenticates and encrypts a JSON value with AES-256-GCM, a fresh 96-bit OS nonce and the policy identity as associated data. Store the returned `znxseal1:` string unmodified. `znx.tee.unseal(blob)` verifies authentication before decoding. There is no replay counter. A valid older blob can still be opened under the same identity.
* The software provider creates a separate account secret in `~/.zenox/tee-v1.sk` on first seal or quote. The host manages this file, outside program filesystem permissions. HKDF-SHA-256 separates signing and sealing material. The provider never reads the owner's signing secret. Protect this software secret from other users and backup exposure. Losing it prevents recovery. Re-encrypt under the intended policy before retiring a key or changing the vault.
* The signed identity covers the canonical vault payload, including its owner key, excluding the signature itself. Re-signing an unchanged policy preserves access. A changed policy, owner, or host key changes the derived identity. Unsigned development vaults also bind to the canonical project directory. Exclude unsigned projects from production trust.
* Unsealed contents exist in process memory. Keep secrets out of printed output and full in-memory `why()` trees. The audit log exports only projected event metadata.

## 3. Challenge and verify

A verifier creates a fresh unpredictable nonce. Pass the received string to `znx.tee.attest(nonce)` (1–1024 UTF-8 bytes). Serialize the result with `std.json.stringify`. The outer object includes base64 `payload`, `public_key` and `signature`. Pin the attestation public key out of band, independently of the signed vault owner. Verify the ML-DSA-65 signature on the exact decoded payload before interpreting its claims. Do not sign or verify a reserialized copy. The following verifier uses the Python reference installation's `pqcrypto` library.

```python
import base64
import hashlib
import json
from pqcrypto.sign import ml_dsa_65

def verify_software(quote, pinned_pk, nonce, expected_runtime, expected_vault):
    decode = lambda field: base64.b64decode(quote[field], validate=True)
    raw = decode("payload")
    if decode("public_key") != pinned_pk or not ml_dsa_65.verify(pinned_pk, raw, decode("signature")):
        raise ValueError("Untrusted software signature")
    claims = json.loads(raw)
    expected = {
        "format": "zenox-software-quote-v1", "algorithm": "ML-DSA-65",
        "mode": "software", "hardware_backed": False, "signed_vault": True,
        "nonce": nonce, "vault_id": expected_vault,
        "public_key_sha3_256": hashlib.sha3_256(pinned_pk).hexdigest(),
        "runtime_sha3_256": expected_runtime,
    }
    if any(claims.get(k) != v for k, v in expected.items()):
        raise ValueError("Quote policy mismatch")
    return claims
```

Expire outstanding challenges and consume each nonce once. The executable hash covers the running image on disk. For the CLI it does not identify the input script. An embedded native program includes its attached program data. A software signer cannot establish host integrity on its own. See the [IETF attestation architecture](https://www.rfc-editor.org/rfc/rfc9334.html), [FIPS 204](https://csrc.nist.gov/pubs/fips/204/final) and [NIST GCM guidance](https://csrc.nist.gov/pubs/sp/800/38/d/final).

## 4. Collect a report

```sh
zenox run example.znx --provenance provenance.json
zenox audit-report --standard soc2 --trusted-key vault_owner.pk --out review.json
zenox audit-report --standard iso27001 --provenance provenance.json --out review.html
zenox audit-report --standard ai-safety --out safety.json
```

The report command never executes project code. It accepts `--manifest FILE`, defaults to the nearest active manifest and defaults to `soc2`. The `.html` report is offline and script-free. The JSON output uses schema `zenox-audit-v1`. Keep the manifest, release digest, owner pin, log and report together in a protected review archive. Give each run a unique log filename to retain earlier records.

| Evidence | What to inspect |
|---|---|
| Vault | Check `signature`, `owner_pin_supplied`, policy digest and effective ceilings. Without a trusted pin, verification checks the key supplied by the manifest. Environment and MCP configuration are summarized to avoid exposing credentials. |
| Dependencies | Each declared component includes its pinned version, SHA3-256 and installed integrity result. Use `zenox sbom --format cyclonedx` for a separate inventory. The vault signature excludes dependency entries. |
| Provenance | Explicit `--provenance FILE.json` takes priority. Otherwise the report looks beside the manifest for `.zenox/provenance.json`, then `provenance.json`. No log means “not collected”. A log contains IDs, event categories, causal parents, timestamps, locations and completion metadata. The digest fingerprints the observed bytes. The log is unsigned, so independently retain and authenticate it. |
| Findings | Invalid signatures, mismatched logs and failed component checks return a nonzero exit code. Review any saved failure report. An unsigned development manifest produces findings. A successful exit only means the evidence collection and integrity checks completed. |

### Review scope by standard

* [SOC 2](https://www.aicpa-cima.com/resources/landing/system-and-organization-controls-soc-suite-of-services) maps access, operations and change management to technical evidence. Review access approvals, monitoring, change tickets and the observation period separately with the auditor.
* [ISO/IEC 27001](https://www.iso.org/standard/27001) maps access controls, logging and cryptography to review prompts. Retain the organization’s scope, risk assessment, statement of applicability, training records and audit results.
* [AI safety and NIST AI RMF](https://www.nist.gov/itl/ai-risk-management-framework) highlights authority, evaluation evidence and monitoring. Inspect traces against an approved task, threat model and evaluation plan. Test model behavior, bias, failure recovery and human oversight separately.

## 5. Reproduce performance and containment measurements

Run `python benchmarks/compare.py --zenox dist/native/zenox.exe --runs 5 --iterations 5000 --out comparison.json` on Windows. On Linux or macOS substitute the native executable path. The runner checks equal integer results, alternates execution order and reports raw samples. Read [the methodology](../benchmarks/README.md) before interpreting results.

## 6. Licensing and governance

Zenox project metadata continues to declare [Apache-2.0](../LICENSE-APACHE). [LICENSE-MIT](../LICENSE-MIT) contains the MIT text for components offered under those terms. Check the applicable component's license and preserve its notices. The presence of both reference texts alone does not relicense third-party code. See the [Apache Software Foundation](https://www.apache.org/licenses/LICENSE-2.0) and [OSI MIT text](https://opensource.org/license/mit). Neither license certifies security, operational controls or fitness for a regulated workload.
