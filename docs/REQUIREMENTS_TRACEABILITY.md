# ILLUKI DAO — Requirements Traceability Matrix

**Status: Draft — planning aid only; not ratified or operational.**

This matrix connects Project Requirements Document IDs to the source blueprint, open decisions, acceptance evidence, and gate reviews. It does not resolve any open decision or claim compliance.

| ID | Requirement | Source | Open dependency | Verification | Status |
| --- | --- | --- | --- | --- | --- |
| R-001 | Every proposal identifies status, authority, scope, sponsor, evidence, and affected groups. | `ILLUKIDAO.md` proposal lifecycle | OD-01, OD-07 | Template/document review | Proposed |
| R-002 | Repository material distinguishes design, pilot, ratified, and operational status. | `docs/OPERATING_MODEL.md` | OD-01 | Cross-document review | Proposed |
| R-003 | Delegated roles have scope, limits, term or expiry, review, and appeal. | `ILLUKIDAO.md` constitutional principles | OD-01, OD-07 | Policy review and simulation | Proposed |
| R-004 | Proposal lifecycle includes intake, review, revision, decision, challenge, execution, and closeout. | `ILLUKIDAO.md` proposal lifecycle | OD-03, OD-07 | Process walkthrough | Proposed |
| R-005 | Formal rules publish eligibility, denominator, notice, quorum, threshold, invalid participation, recount, challenge, appeal, and timelock before participation. | `ILLUKIDAO.md` implementation and open decisions | OD-02, OD-03 | Rules review and mock tally | Proposed |
| R-006 | Public information and advisory input do not require a wallet or unnecessary personal data. | `ILLUKIDAO.md` Layer 1 and fair-access principle | OD-02, OD-06 | Accessibility/privacy review | Proposed |
| R-007 | Formal participation includes equivalent accessible routes and anti-coercion controls. | `ILLUKIDAO.md` fair-access and membership sections | OD-02, OD-06 | Accessibility, privacy, and pilot evidence | Proposed |
| R-008 | Eligibility and anti-Sybil methods disclose effectiveness, risks, exclusion, and data use. | `ILLUKIDAO.md` membership/privacy principles | OD-02 | Privacy and process review | Proposed |
| R-009 | Proposal, eligibility, review, tallying, custody, execution, and audit responsibilities are separated where practical. | `ILLUKIDAO.md` constitutional principles and operating model | OD-01, OD-05 | Responsibility/role review | Proposed |
| R-010 | Conflicts are disclosed and affected people recuse or receive review. | `ILLUKIDAO.md` conflicts section | OD-07 | Conflict-register review | Proposed |
| R-011 | Removal, recall, and disputes provide notice, response, reasoned findings, appeal, and retaliation safeguards. | `ILLUKIDAO.md` recall, appeals, and due-process sections | OD-03, OD-07 | Mock dispute and policy review | Proposed |
| R-012 | Automated tools cannot alone determine eligibility, sanctions, slashing, or removal. | `ILLUKIDAO.md` human-responsibility principle | OD-02, OD-05, OD-07 | Product and policy review | Proposed |
| R-013 | No vote alone moves funds; execution matches approved scope and payload. | `ILLUKIDAO.md` treasury/execution section | OD-01, OD-04, OD-05 | Transaction-simulation evidence where authorized | Proposed |
| R-014 | Financial proposals include budget, caps, milestones, conflicts, reporting, cancellation, and closeout. | `ILLUKIDAO.md` treasury controls | OD-04 | Proposal review and closeout drill | Proposed |
| R-015 | No treasury, signers, keys, recovery material, or financial controls are created by the PRD or repository merge. | Repository status boundaries | OD-01, OD-05 | Repository and authority audit | Proposed |
| R-016 | Processes minimize and document sensitive data before collection. | `ILLUKIDAO.md` privacy principles | OD-02, OD-06 | Privacy-impact review | Proposed |
| R-017 | Public records exclude secret keys, credentials, recovery material, and sensitive security details. | Repository ground rules | OD-01, OD-05, OD-08 | Repository and security review | Proposed |
| R-018 | Future technical designs document threat model, failures, incident response, recovery, and independent review. | `ILLUKIDAO.md` security section | OD-05, OD-08 | Threat-model review | Proposed |
| R-019 | Pause authority is narrow, reasoned, time-limited, reviewable, and cannot silently become governance or spending. | `ILLUKIDAO.md` Guardian/emergency sections | OD-08 | Pause drill and review | Proposed |
| R-020 | Participation and review accommodate different languages, devices, wallets, and abilities. | `ILLUKIDAO.md` fair-access principle | OD-06 | Accessibility test | Proposed |
| R-021 | Eligibility and tally outcomes can be independently reproduced from protected evidence. | `ILLUKIDAO.md` accountability principles | OD-02, OD-03 | Independent mock recount | Proposed |
| R-022 | Requirements and evidence remain linked and traceable as documents change. | Repository maintainability goal | All | Documentation review | Proposed |

## Gate dependencies

| Gate | Requirement IDs | Blocking open decisions | Required evidence |
| --- | --- | --- | --- |
| Requirements baseline | R-001–R-022 | OD-01–OD-08 remain visible | Approved editorial review and traceability check |
| Policy and authority | R-001–R-012 | OD-01, OD-02, OD-03, OD-07 | Qualified reviews and authorized decision records |
| Non-financial simulation | R-004–R-012, R-020–R-021 | OD-02, OD-03, OD-06, OD-07 | Reproducible mock records and independent observer report |
| Technical evaluation | R-009, R-013, R-015–R-019 | OD-01, OD-04, OD-05, OD-08 | Non-production threat model and independent reviews |
| Authorized pilot or operation | R-001–R-022 | All applicable decisions must be resolved or explicitly deferred with authority | Decision record, scope, safeguards, stop conditions, and review date |

## Traceability rules

- Proposed and test status values do not imply compliance or authorization.
- A requirement cannot be closed solely by adding the requirement text to a document.
- Closing a requirement requires evidence appropriate to the gate and an independently verifiable record.
- Sensitive evidence may remain restricted only when the public record states the limitation and how appropriately authorized reviewers can inspect it.
- If a source document changes, affected requirement IDs and verification evidence must be reviewed together.
