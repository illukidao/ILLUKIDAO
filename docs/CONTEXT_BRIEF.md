# Context brief and gap analysis

**Review status:** Repository source documents were read on `docs/project-page-and-profile-links` before implementation. This is a technical context summary, not an endorsement, ratification, legal opinion, or operational status change.

## Existing repository state

The repository is documentation-first and has no contract package, build configuration, deployment scripts, or application code. It already contains a substantial governance blueprint and safeguards:

- `ILLUKIDAO.md` defines the seven mandates, 144 seats in 12 circles, proposed quorums, accountability, Guardian limits, constitutional referendum, proposal lifecycle, treasury controls, privacy, security, and phase gates.
- `docs/OPERATING_MODEL.md` distinguishes design, pilot, ratified, and operational status and requires separate evidence for each transition.
- `docs/ULTIMATE_CONSTITUTIONAL_FRAMEWORK.md`, `docs/BILL_TEMPLATE.md`, and `docs/SPECIAL_CONSIDERATIONS_REGISTER.md` provide constitutional hierarchy, bill review, and escalation templates.
- `docs/NON_FINANCIAL_PILOT_RUNBOOK.md` and `docs/NON_FINANCIAL_PILOT_AUTHORIZATION_TEMPLATE.md` describe bounded, non-authorizing simulations and stop conditions.
- `docs/OPEN_DECISIONS.md` records OD-01 through OD-08 as unresolved. `docs/LAUNCH_CHECKLIST.md` gates progression on independent evidence.
- `docs/MEMBERSHIP_POLICY_DRAFT.md`, `docs/CONFLICTS_AND_CONDUCT_DRAFT.md`, `docs/PRIVACY_DATA_HANDLING_DRAFT.md`, and `docs/SECURITY_INCIDENT_RESPONSE_DRAFT.md` are explicitly draft policies, not active services.
- `docs/CIRCLE_CHARTER_TEMPLATE.md`, `docs/PROPOSAL_TEMPLATE.md`, `docs/DECISION_RECORD_TEMPLATE.md`, and `docs/PROPOSALS/` provide process artifacts.
- `docs/PROJECT_REQUIREMENTS.md`, `docs/PROJECT_REQUIREMENTS_INDEX.md`, and `docs/REQUIREMENTS_TRACEABILITY.md` contain an earlier deliberately tool-neutral requirements baseline.
- `README.md`, `profile/README.md`, `CONTRIBUTING.md`, `AGENTS.md`, `.github/ISSUE_TEMPLATE/*`, and `.github/PULL_REQUEST_TEMPLATE.md` establish navigation and status/safety rules.

## Gaps against this build specification

1. No executable Solidity contracts, membership interface, test harness, package manifest, lint/build workflows, deployment/verification scripts, or network configuration existed.
2. No PRD or contributor/partner-facing Getting Started guide existed.
3. Candidate tooling (Safe, Snapshot, SafeSnap/Reality, Zodiac, Gardens, Blockscout) was described as unevaluated; there were no implementation/configuration boundaries for it.
4. Node security bonding, privacy-preserving attestation, token purpose, distinct NFT classes, and testnet-only deployment were not compiled into an implementation blueprint.
5. The repository did not provide acceptance tests for badge expiry, soulbound transfers, removal conditions, or exact 96/120 seat thresholds.

## Conflicts and authoritative resolution

The architecture in the new `docs/PRD.md` and implementation brief controls this scaffold when it conflicts with earlier candidate language. Most source docs are compatible on status boundaries, privacy, separation of authority, due process, and no deployment-as-proof. Specific tensions to preserve visibly:

- `ILLUKIDAO.md` currently allows attendance accommodations and a review before removal when participation falls below 60%; the requested architecture specifies automatic removal triggers. The scaffold records metrics and triggers, while retaining appeal, leave/conflict exclusions, and a finalization window to avoid unsafe silent removal. Policy approval and a tested, fair exception process remain launch gates.
- Existing Layer 2 language treats six-month inactivity as a possible renewal prompt, while the requested specification says badge expiry after six months of inactivity. The scaffold makes inactivity expiry explicit and records activity on-chain; this is a privacy and gas trade-off for review.
- Existing Layer 3 language makes the contributor credential time-limited as a possible design; the specification requires a vesting NFT with expiry/revocation. The scaffold implements a non-transferable time-bounded contribution credential; it is not an asset or compensation promise.
- Existing Guardians can be 7–9 and constitutional procedures have open operational details. The scaffold treats seven as a minimum/configurable council size and does not implement a production voting oracle or governance authority.
- Earlier `docs/PROJECT_REQUIREMENTS.md` explicitly declines to select blockchain, NFTs, or named tools. This build selects Gnosis Chain and a software scaffold for evaluation only; that earlier PRD is retained as a historic, tool-neutral requirements baseline, not a deployment approval.
- The requested tool stack cannot safely be represented as already compatible or installed. Integration documents therefore define configuration and verification gates, not live integrations. No Safe, Snapshot, Zodiac, Gardens, Blockscout instance, signing group, or production service is created here.

## Phased work plan / gates

- [x] Phase 0 — read source files; record context, gaps, and conflicts here.
- [x] Phase 1 — author versioned `docs/PRD.md`, decision log, and navigation links.
- [x] Phase 2 — add `GETTING_STARTED.md` with four audience paths and Chiado-only instructions.
- [x] Phase 3 — add Solidity membership/accountability scaffold and tests.
- [x] Phase 4 — add Chiado deployment and verification scripts/configuration; fail closed outside testnet.
- [x] Phase 5 — link documentation graph and add CI workflows.
- [ ] Phase 6 — run installed toolchain build, tests, lint, and deployment dry run. This GitHub file-edit environment has no shell/workspace, so local execution evidence cannot honestly be claimed; CI is configured to perform validation on push.

## Current status

All delivered code and operational integrations are **scaffolded, not deployed**. No real funds, keys, member data, or on-chain authority are used. See `docs/BUILD_SUMMARY.md` and `docs/OPEN_DECISIONS.md` for remaining checks and owners.
