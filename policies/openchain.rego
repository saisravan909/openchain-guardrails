# SPDX-License-Identifier: Apache-2.0
package openchain.conformance

import rego.v1

deny contains msg if {
	not input.controls.has_license
	msg := "[ISO/IEC 5230 §3.3] Missing root LICENSE file. Add an OSI-approved license file."
}

deny contains msg if {
	input.controls.has_license
	not input.controls.is_approved_osi_license
	msg := "[ISO/IEC 5230 §3.3] Root LICENSE is not recognized as an approved OSI license (Apache-2.0 or MIT)."
}

deny contains msg if {
	not input.controls.has_contributing_guide
	msg := "[ISO/IEC 5230 §3.1] Missing CONTRIBUTING.md. Document inbound contribution and DCO/CLA expectations."
}

deny contains msg if {
	not input.controls.has_openchain_playbook
	msg := "[ISO/IEC 5230 §3.1] Missing docs/openchain-playbook.md. Provide living contributor guidance."
}

deny contains msg if {
	not input.controls.has_codeowners
	msg := "[ISO/IEC 5230 §3.2] Missing CODEOWNERS file. Define clear escalation and review ownership."
}

deny contains msg if {
	not input.controls.has_security_policy
	msg := "[ISO/IEC 18974 §3.1] Missing SECURITY.md. Define vulnerability reporting and disclosure contacts."
}

deny contains msg if {
	not input.controls.has_pr_template
	msg := "[ISO/IEC 5230 §3.4] Missing .github/PULL_REQUEST_TEMPLATE.md for pull-request compliance attestation."
}

deny contains msg if {
	input.controls.spdx_tagged_files < 1
	msg := "[ISO/IEC 5230 §3.4] No SPDX-License-Identifier headers detected in source/policy files."
}

deny contains msg if {
	not input.controls.has_spdx_sbom
	msg := "[ISO/IEC 18974 §3.2] Missing SPDX SBOM artifact (sbom.spdx.json) for component and vulnerability tracking."
}
compliant if {
	count(deny) == 0
}

report := {
	"standard": ["ISO/IEC 5230", "ISO/IEC 18974"],
	"repository": input.repository,
	"commit_sha": input.commit_sha,
	"compliant": compliant,
	"violation_count": count(deny),
	"violations": deny,
}
