# Context brief and gap analysis

**Review status:** Repository source documents were audited against the master build prompt on 2026-12-02. This is a technical context summary, not an endorsement, ratification, legal finding, or deployment approval.

## Existing repository state

The repository is primarily documentation-first and includes a governance blueprint, policy drafts, and a Solidity/Hardhat scaffold.

- `ILLUKIDAO.md` defines the seven mandates, 144 seats in 12 circles, proposed quorums, accountability, Guardian limits, constitutional referendum, proposal lifecycle, treasury controls, privacy, security, and phased launch gates.
- `ILLUKI_DAO_MASTER_PROMPT.md` defines the build deliverables, architecture, anti-stall protocol, and phase gates.
- `docs/OPERATING_MODEL.md` distinguishes design, pilot, ratified, and operational status.
- `docs/ULTIMATE_CONSTITUTIONAL_FRAMEWORK.md`, `docs/BILL_TEMPLATE.md`, and `docs/SPECIAL_CONSIDERATIONS_REGISTER.md` provide constitutional hierarchy, bill review, and escalation templates.
- `docs/NON_FINANCIAL_PILOT_RUNBOOK.md` and `docs/NON_FINANCIAL_PILOT_AUTHORIZATION_TEMPLATE.md` describe bounded, non-authorizing simulations and stop conditions.
- `docs/OPEN_DECISIONS.md` records OD-01 through OD-08. `docs/LAUNCH_CHECKLIST.md` gates progression on independent evidence.
- `docs/MEMBERSHIP_POLICY_DRAFT.md`, `docs/CONFLICTS_AND_CONDUCT_DRAFT.md`, `docs/PRIVACY_DATA_HANDLING_DRAFT.md`, and `docs/SECURITY_INCIDENT_RESPONSE_DRAFT.md` are draft policies, not adopted rules.
- `contracts/membership/` contains participant, contributor, and steward credential contracts. `contracts/modules/` contains accountability and threshold modules.
- `test/` contains membership, removal, and threshold tests, but the removal test has a placeholder and compile/runtime issues must be verified in a real toolchain.
- `config/` contains Chiado and mainnet metadata plus candidate Zodiac/SafeSnap configuration JSON.
- `README.md`, `CONTRIBUTING.md`, `AGENTS.md`, and `.github/copilot-instructions.md` establish navigation and build safety rules.

## Gaps against this build specification

1. `test/removal-logic.test.ts` contains `await accountability.setTokenForSeat` as a placeholder and calls `registerSeat`, neither of which establishes a valid implementation path.
2. `StewardAccountability.sol` does not expose a valid public seat-registration implementation matching the removal test. Its `_checkSeat` function depends on `tokenForSeat` being populated.
3. `scripts/deploy/deploy-membership.ts`, `scripts/deploy/deploy-modules.ts`, and `scripts/verify/verify-contracts.ts` are absent despite `package.json` scripts.
4. `.github/workflows/test.yml` and `.github/workflows/lint.yml` are absent despite build-summary claims that CI is configured.
5. No dependency lockfile is present, so `npm ci` cannot currently be used reproducibly.
6. Candidate Safe, Snapshot, SafeSnap/Reality, Zodiac, Gardens, and Blockscout integrations are documented but not installed or independently verified.
7. The README does not yet expose the complete master-prompt documentation graph, including PRD, Getting Started, build summary, decisions, and all subsystem documents.

## Conflicts and authoritative resolution

The architecture in `ILLUKI_DAO_MASTER_PROMPT.md` and `docs/PRD.md` controls this scaffold where it conflicts with earlier language.

- `ILLUKIDAO.md` allows accommodations and review before removal below 60%; the requested architecture specifies objective removal triggers with appeal. The scaffold should remain a due-process test, not an automatic authority.
- The requested six-month participant inactivity rule is implemented in `ParticipantBadge.sol` as 180 days.
- Contributor credentials are implemented as revocable, non-transferable history records with expiry rather than monetary vesting.
- Guardian spending remains prohibited; no Safe or execution module is active.
- `docs/PROJECT_REQUIREMENTS.md` is retained as a historic baseline. `docs/PRD.md` is the current software-scaffold specification.
- Named integrations are candidate tools, not evidence of compatibility or deployment.

## Phased work plan / verified gates

- [x] Phase 0 — source and repository context reviewed.
- [x] Phase 1 — PRD and decision context exist.
- [x] Phase 2 — four audience paths exist in `GETTING_STARTED.md`.
- [ ] Phase 3 — membership/accountability implementation is incomplete until code, tests, and toolchain validation pass.
- [ ] Phase 4 — deployment scripts and Chiado dry-run evidence are missing.
- [ ] Phase 5 — documentation graph and actual CI workflows are incomplete.
- [ ] Phase 6 — no build, test, lint, dry-run, or independent review evidence exists.

## Current status

All existing code and operational integrations remain **scaffolded, unvalidated, and undeployed**. No real funds, keys, member data, or on-chain authority are used. See `docs/BUILD_SUMMARY.md` and `docs/OPEN_DECISIONS.md` before any next phase.

## Autonomous audit decision

The existing source scaffold is not to be represented as a passing build. The lower-risk decision is to mark the affected phases incomplete until reproducible commands and evidence exist. This decision is recorded in `docs/DECISIONS.md`.
