# Contributing to OpenChain Guardrails

Thank you for contributing to this reference implementation. To maintain compliance with OpenChain ISO/IEC 5230 and 18974 standards, all pull requests are validated automatically by our CI pipeline.

## Contribution Steps

1. Fork the repository and create a feature branch from `main`.
2. Ensure any new script, workflow, or policy file includes `SPDX-License-Identifier: Apache-2.0` at the top of the file.
3. Update `docs/openchain-playbook.md` if your change modifies governance workflows or developer expectations.
4. Open a pull request and complete the checklist in `.github/PULL_REQUEST_TEMPLATE.md`.

## Automated Checks

Every pull request runs two automated gates:

* **Docs-as-Code Linting:** Validates Markdown structure and readability.
* **Policy-as-Code Gate:** Evaluates repository metadata and SPDX hygiene using Open Policy Agent (OPA).
