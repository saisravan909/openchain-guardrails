# OpenChain Contributor and Maintainer Playbook

This playbook translates **OpenChain License Compliance (ISO/IEC 5230)** and **OpenChain Security Assurance (ISO/IEC 18974)** into everyday engineering practices for contributors and maintainers.

## 1. Purpose and Scope

Every repository governed by this playbook maintains a continuous, verifiable compliance posture without relying on manual pre-release bottlenecks. Automated CI checks validate documentation clarity, license headers, and security policies on every pull request.

## 2. Inbound Contribution Hygiene

Before opening a pull request, contributors must verify three baseline items:

1. **License Compatibility:** New third-party dependencies must use OSI-approved licenses compatible with this repository's `Apache-2.0` license.
2. **SPDX Header Identification:** New code, policy, and automation scripts must include an `SPDX-License-Identifier` header on line 1.
3. **Origin Attestation:** Contributors confirm they have the right to submit the contribution under the project's outbound license.

## 3. Outbound Release and SBOM Assurance

Before tagging a release:

* Confirm the `OpenChain Conformance CI` workflow passes on the target commit.
* Archive the generated `conformance-report.json` artifact alongside release notes to provide downstream consumers with verifiable provenance.

## 4. Escalation and OSPO Support

If a dependency license is ambiguous or a security vulnerability is discovered:

* **License Questions:** Tag `@ospo-reviewers` via `CODEOWNERS` in the pull request.
* **Security Vulnerabilities:** Follow the private reporting instructions in `SECURITY.md` rather than opening a public issue.
