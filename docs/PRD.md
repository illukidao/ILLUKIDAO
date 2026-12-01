# ILLUKI DAO Product Requirements Document

**Version:** 1.0.0 · **Status:** implementation baseline / design proposal · **Updated:** 2026-12-01  
**Authority:** This PRD is authoritative for the software scaffold and supersedes conflicting implementation/design language in earlier requirements drafts. It does not ratify a constitution, form a legal entity, authorize funds, appoint roles, issue real credentials, or establish operational authority. The architecture supplied for this build is the design target; unresolved founding and tool decisions remain subject to review.

## 1. Problem, goals, and non-goals

### Problem
The repository has a detailed seven-layer stewardship blueprint but no executable representation of credentials, accountability thresholds, test evidence, deployment limits, or technical onboarding. A technical team cannot reproduce even a harmless testnet demonstration from the current docs alone.

### Goals
- Specify a seven-layer DAO for stewardship of alignment, infrastructure, treasury, and node security for EVE/NOAH personal-AI services.
- Make authority, thresholds, lifecycle, safeguards, and evidence testable and traceable.
- Provide a compilable, testable membership/accountability scaffold and a Gnosis Chiado-only deployment route.
- Keep EVE free; distinguish security-bond/token utility from governance power; separate three NFT classes.
- Link existing design, policy, pilot, requirements, and launch-gate docs without implying adoption.

### Non-goals
No mainnet deployment, real funds, production keys, live Snapshot/Safe/Zodiac/Gardens integrations, legal formation, credential enrollment, identity database, token launch, investment advice, production node software, or claim that a smart contract can verify truth, human judgment, private inference, or alignment. EVE access is not token-gated.

### Success measures
- Contracts compile with pinned toolchain and CI tests assert expiry, soulbound behavior, removal rules, and 96/120 thresholds.
- Chiado deployment script fails closed on non-Chiado chain and verifies deployed addresses on the selected explorer.
- Every required product and governance doc is reachable from README and this PRD; unresolved items retain owners/next actions.
- No testnet stage is represented as ratification, audit, production readiness, or legal approval.
- Later pilot metrics: tally reproducibility, accessibility of routes, participation/rationale/report coverage, appeals resolved within policy, privacy incidents/remediation, and budget reconciliation; publish limitations and avoid single-metric optimization.

## 2. Personas and top-level stories

| Persona | Need / acceptance outcome |
| --- | --- |
| Free user | Generate a personal chart without buying a token or joining governance; understand EVE is free and private data is not a DAO input. |
| Participant | Enroll free through approved, privacy-reviewed route; hold a time-bound badge; have Layer 2 decisions capped and inactivity/renewal/appeal rules disclosed. |
| Contributor | Submit and review a skill or other work against published criteria; receive contribution history credential only after review; submit proposals and conviction signals. |
| Curator | Be elected by Layer 3 for six months; decide domain quality, curator NFT issuance/royalty rates and bounded domain budgets; be recallable and appealable. |
| Ambassador candidate | See eligibility, election, term, circles, quorum, rationale/report/attendance duties and removal/appeal process before accepting a 12-month seat. |
| Guardian | Be nominated by Layer 5 and confirmed at 5/6; narrowly veto/pause on specified grounds, handle appeals, and never spend treasury funds. |
| Node operator | Understand stake-to-serve, data-custody boundaries, TEE/MPC and ZK attestation requirements, incident handling, and prospective slashing policy before serving. |
| Partner | Evaluate documented authority/status, technical interfaces, privacy/security limits, testnet process, and responsible contact/review gates without assuming a legal or commercial commitment. |

## 3. Seven layers and acceptance criteria

1. **Observer:** read public information and submit clearly non-binding polls without wallet or membership. Acceptance: poll UI/material labels signal only; no execution path.
2. **Participant:** free soulbound ERC-721 badge, one-year validity, renewal, revocation, and expiry after 180 days of recorded inactivity; binding only on low-stakes matters within a separately approved cap. Acceptance: contract rejects expired/revoked/inactive credentials and transfer attempts; policy/accessibility route remains available without public wallet where approved.
3. **Contributor:** submit proposals, curate work, sustain support through Gardens-style conviction signaling, and receive time-bounded contribution history NFT. Acceptance: issuer, expiry, revocation and no-compensation boundary explicit; signal cannot transfer funds or increase constitutional vote power.
4. **Curator:** Layer 3 election, six-month terms, domain quality gate; binding domain actions limited to curator NFT issuance, royalty rates, and approved domain budgets; veto limited to low-quality submissions. Acceptance: scoped Safe permissions and independent appeal defined before operation.
5. **Steward Assembly (144):** 12 circles × 12; 12-month staggered terms, soulbound Steward NFT, full-chamber votes on reserved matters. Ordinary quorum 96/144; constitutional/slashing quorum and affirmative support 120/144. Participation target ≥80% in rolling 3 months; below 80% probation, below 60% removal trigger. Rationale due in 3 days; missing rationale counts against participation. Monthly report; two misses probation. At least one of two quarterly assemblies; consecutive misses review. Two consecutive probation periods or >2 participation failures in 6 months vacates seat; burn credential and start by-election within 30 days. Appeal to Layer 6 within 7 days; decision final. Contract records objective events but relies on authorized evidence reporters and challenge adjudication; no algorithm claims to assess rationale quality or circumstances.
6. **Guardian Council (7–9):** Layer 5 nomination; confirmation by 5/6 of 144; 18-month staggered terms. Constitutional veto and emergency pause are narrow, reasoned, time-limited; appellate removal review. Acceptance: no spending capability, defined pause scope/expiry/review/restore, auditable reason and conflict disclosures.
7. **Constitutional Assembly:** joint Layer 5 and 6 sitting plus binding member referendum for amendments, layer structure and 144-seat composition. Acceptance: at least 30-day notice, published eligibility/denominator/tally/recount, member turnout threshold and cooling-off/timelock set in approved policy; no amendment retroactively validates prohibited action.

### User stories by deliverable
- As a contributor, I can follow `GETTING_STARTED.md` to install, test and submit a change; acceptance: exact commands, prerequisites, sample env, safety boundary and doc links exist.
- As a technical operator, I can deploy only to Chiado and verify source; acceptance: network guard, environment configuration, address receipts and verifier exist; mainnet attempt fails.
- As a reviewer, I can trace every architecture and policy requirement to source and test; acceptance: context brief, decision log, linked docs, workflows and build summary exist.
- As an affected member, I can challenge eligibility or removal; acceptance: notice, 7-day appeal, Guardian reviewer, reasoned outcome, and non-wallet/accessibility route are required by policy before any production authority.

## 4. Functional requirements

| ID | Requirement | Verification / dependency |
| --- | --- | --- |
| FR-01 | Layer 1 public information and explicitly advisory polls. | Docs/UI label; no execution. |
| FR-02 | Layer 2 free non-transferable badge, renewal, revocation, annual expiry and six-month inactivity expiry. | Hardhat unit tests; OD-02/06. |
| FR-03 | Layer 3 contribution record with expiry/revocation; submit proposal/conviction signals. | Contract/interface and documentation; signal integration not deployed. |
| FR-04 | Layer 4 six-month election terms and domain-only authority. | Snapshot/Voting and permission config; OD-03/05. |
| FR-05 | Layer 5 144 seats, 12 circles, exact 96/120 thresholds and accountability events/removal/appeal/burn/by-election tracking. | Unit tests and removal module; election/attestation/reporting remain external evidence. |
| FR-06 | Layer 6 Guardian veto/pause and appeal; no spending rights. | Roles manifest and policy; real Safe module not deployed. |
| FR-07 | Layer 7 joint chamber plus member referendum with notice, threshold, cooling-off and review. | Process docs; full referendum mechanism is not deployed. |
| FR-08 | Safe custody with per-layer signer scopes, hardware keys and signer continuity. | `TREASURY.md`; no Safe deployed. |
| FR-09 | Snapshot spaces per layer; badge, contributor, curator and seat-gated strategies. | `VOTING.md`; no spaces deployed. |
| FR-10 | SafeSnap/Zodiac Reality challenge period/bond/cooldown and exact-payload execution. | `EXECUTION.md`; version/network compatibility review required. |
| FR-11 | Zodiac Roles Modifier least-privilege permissions; Governor subDAOs; Garden-style Layer 3 signaling. | Configuration docs only; no modules deployed. |
| FR-12 | Blockscout-verifiable public treasury and contract events. | Chiado verification guide; no live deployment. |
| FR-13 | Token is node security bond, private inference/encrypted custody payment and reputation-adjusted delegation (quadratic/diminishing returns), not EVE access or plutocratic alignment vote. | `TOKENOMICS.md`; no token contract or launch. |
| FR-14 | Separate Stewardship Membership (soulbound), Agent-Bound (private metadata), and transferable Curator/Skill NFT with royalties. | `NFTS.md`; only membership credential scaffolding here. |
| FR-15 | Nodes require private inference in TEE/MPC, encrypted memory custody, ZK governance attestations and auditable chart verification; stake-to-serve slashing for privacy breach, incorrect inference, censorship or collusion. | `NODE_OPERATIONS.md`; no claim of implementation; due process and security review first. |

## 5. Technical architecture and sequence

### Layer stack
```mermaid
flowchart BT
 L1["1 Observer: read / signal"] --> L2["2 Participant: badge / bounded vote"] --> L3["3 Contributor: proposals / conviction"] --> L4["4 Curator: domain gate"] --> L5["5 Steward Assembly: 144 / 12 circles"] --> L6["6 Guardian: veto, pause, appeal"] --> L7["7 Constitutional Assembly: joint vote + referendum"]
```

Layers are mandates, not human worth. Escalation is by scope/risk; no layer implies unbounded permissions.

### Treasury flow
```mermaid
flowchart LR
 P[Proposal with cap, milestones, conflicts] --> V[Layer-specific Snapshot vote]
 V --> Q{Quorum and threshold met?}
 Q -- no --> X[Reject / revise; no transfer]
 Q -- yes --> S[SafeSnap / Reality challenge and timelock]
 S --> G[Guardian narrow veto/pause check]
 G -->|no veto, challenge cleared| SAFE[Scoped Gnosis Safe multisig]
 G -->|valid veto or incident pause| H[Hold, review, appeal / expiry]
 SAFE --> B[Blockscout receipt and public reconciliation]
```

### Voting flow
```mermaid
sequenceDiagram
 participant M as Eligible member / layer
 participant SS as Snapshot space
 participant R as Published rule & strategy
 participant C as Challenge/recount reviewer
 participant E as SafeSnap execution (eligible actions only)
 M->>SS: Cast vote at published snapshot
 SS->>R: Apply layer-specific eligibility and threshold
 R->>C: Publish denominator, quorum, tally and evidence
 C-->>R: Challenge/recount outcome
 alt passed and no unresolved challenge
 R->>E: Exact approved payload after cooldown
 else failed or challenged
 R-->>M: No execution; publish reason and remedy
 end
```

### Removal flow
```mermaid
flowchart TD
 A[Record eligible votes, rationales, reports, assemblies] --> M[Compute rolling participation / missed obligations]
 M -->|under 80% or two missed reports| P[Notice + probation; accommodations / response]
 M -->|under 60%, two consecutive probation periods, or >2 failures in 6 months| T[Removal trigger and notice]
 P --> R[Review evidence and exceptions]
 R --> T
 T --> AP{Appeal to Layer 6 within 7 days?}
 AP -->|yes| G[Guardian appellate review; final reasoned outcome]
 AP -->|no / appeal denied| V[Vacate seat; burn Steward NFT]
 G -->|reversed| RE[Restore eligibility / correct record]
 G -->|upheld| V
 V --> BY[By-election initiated within 30 days]
```

### Technical boundaries
Solidity ERC-721 membership contracts use OpenZeppelin v5. Hardhat TypeScript compiles/tests locally. Deploy scripts require `NETWORK=chiado`, chain ID 10200, a test RPC and a disposable deployer key in an untracked `.env`. Gnosis mainnet config is descriptive and blocked from deployment. No external protocol module is silently instantiated; module docs are deployment-time checklists and candidate settings. Blockscout verification is a separate, explicit action.

## 6. Non-functional requirements

- **Privacy:** never put chart, inference, memory or private identity in public NFT metadata or governance calldata. Minimize on-chain events; explain permanent public linkage. Use private metadata and opt-out/non-wallet equivalents where approved.
- **Security:** least privilege; no minting or role admin assumed safe; protect owner/issuer roles; independent audit, invariant/fuzz testing, key recovery and pause drills before any production use. Avoid automated adverse decision based on unverified data.
- **Accessibility:** plain-language, keyboard/screen-reader tested documents; time zones and alternative participation and appeal routes; translations and leave/accommodation process.
- **Gas:** avoid loops over 144 seats on-chain; store per-seat counters and calculate individual eligibility; use events and off-chain reproducible index for aggregate chamber math; no unbounded arrays in critical transactions.
- **Auditability:** stable proposal ID, snapshot block, eligibility denominator, source hash, vote/tally evidence, exact transaction payload, receipts and reconciliation. Public chain data does not prove meaningful consent or legality.
- **Reliability/maintainability:** pinned compiler/tool dependencies and CI; deterministic deploy config; explicit fail-closed network selection; versioned docs and migration plan before changes.

## 7. Dependencies, risks, and open questions

| Risk/dependency | Treatment | Register |
| --- | --- | --- |
| Formation, jurisdiction, operator/signers and legal responsibilities | Must be reviewed before authority or funds. | [OD-01](OPEN_DECISIONS.md) |
| Sybil resistance, badge eligibility and time-bound identity linkage | Privacy impact and accessible alternatives required. | [OD-02](OPEN_DECISIONS.md), [OD-06](OPEN_DECISIONS.md) |
| Elections, secret ballot, count/recount, accommodations, recall due process | Publish rule and independent test. | [OD-03](OPEN_DECISIONS.md) |
| Budget, reserves, spending limits and aggregation | No spending until approved. | [OD-04](OPEN_DECISIONS.md) |
| Snapshot strategies, SafeSnap/Reality, Zodiac, Gardens and module versions | Verify live docs, versions, deployment addresses, chain support, audits and failure modes at implementation time. | [OD-05](OPEN_DECISIONS.md) |
| Alignment interpretation and reporting truth | Human review; contracts record claims, not truth. | [OD-07](OPEN_DECISIONS.md) |
| Guardian pause scope, expiry and restoration | Narrow, time limited, appealable and tested. | [OD-08](OPEN_DECISIONS.md) |
| NFT immutability, public data, compromised issuer and lost keys | Keep metadata minimal; defined issuer rotation and recovery policy required. | `NFTS.md`, `SECURITY_INCIDENT_RESPONSE_DRAFT.md` |
| Node slashing error, TEE/MPC/ZK assumptions, inference error | Independent technical review and due-process evidence before staking. | `NODE_OPERATIONS.md` |

Owners of all unresolved items are **unappointed founding-process roles**, not presumed individuals. `OPEN_DECISIONS.md` lists next actions. No open decision is silently closed by this PRD.

## 8. Phase plan and gates

| Phase | Deliverable | Gate |
| --- | --- | --- |
| 0 | Context brief and source review | Existing docs read; conflicts recorded. |
| 1 | PRD and design decision record | All seven layers, status boundaries, links and unresolved items visible. |
| 2 | Getting Started | Four audience paths; no mainnet instruction; commands reproducible after dependencies installed. |
| 3 | Membership/accountability contracts and tests | Compile and test in CI; independent review before testnet deployment. |
| 4 | Chiado config/deploy/verify | Script fails closed outside chain 10200; dry-run/test RPC and disposable account; no real funds. |
| 5 | Documentation graph and CI | README links all documentation; lint/test workflows configured. |
| 6 | Validation | CI pass and independent review evidence; actual deployment remains separate and not claimed. |

This scaffold has reached documentation/code authoring gates, not an executed build or deployment gate in this API environment. See `BUILD_SUMMARY.md`.

## 9. Document map and supersession

**Current authoritative product and scaffold specification:** this `PRD.md`. **Constitutional intent and limits:** `../ILLUKIDAO.md` (still a design proposal; this PRD does not amend it). When technical details conflict, this PRD and recorded decisions control the scaffold; governance authority conflicts remain blocked pending ratification.

| Document | Relationship |
| --- | --- |
| `CONTEXT_BRIEF.md`, `DECISIONS.md`, `BUILD_SUMMARY.md` | Build context, autonomous choices, and evidence status. |
| `TREASURY.md`, `VOTING.md`, `EXECUTION.md` | Technical integration policy and candidate module settings. |
| `NODE_OPERATIONS.md`, `TOKENOMICS.md`, `NFTS.md` | Node, token and distinct NFT requirements; no launch claim. |
| `OPEN_DECISIONS.md`, `LAUNCH_CHECKLIST.md`, `OPERATING_MODEL.md` | Unresolved founding questions, gate evidence and status boundaries; remain active. |
| `ULTIMATE_CONSTITUTIONAL_FRAMEWORK.md`, `BILL_TEMPLATE.md`, `SPECIAL_CONSIDERATIONS_REGISTER.md` | Draft constitutional hierarchy, bill format and escalation; remain templates, not superseded authority. |
| `MEMBERSHIP_POLICY_DRAFT.md`, `CONFLICTS_AND_CONDUCT_DRAFT.md`, `PRIVACY_DATA_HANDLING_DRAFT.md`, `SECURITY_INCIDENT_RESPONSE_DRAFT.md` | Policy drafts; technical rules here do not activate them. |
| `NON_FINANCIAL_PILOT_RUNBOOK.md`, `NON_FINANCIAL_PILOT_AUTHORIZATION_TEMPLATE.md`, `CIRCLE_CHARTER_TEMPLATE.md` | Pilot and circle governance templates; no authority created. |
| `PROPOSAL_TEMPLATE.md`, `DECISION_RECORD_TEMPLATE.md`, `PROPOSALS/README.md`, `PROPOSALS/FOUNDING_PROCESS_PROPOSAL.md` | Proposal, decision, and founding process artifacts. |
| `PROJECT_REQUIREMENTS.md`, `PROJECT_REQUIREMENTS_INDEX.md`, `REQUIREMENTS_TRACEABILITY.md` | Retained historic tool-neutral requirements baseline; technical assumptions in this v1.0 PRD supersede conflicting tool-neutral statements for this scaffold only. |
| `GETTING_STARTED.md` | Contributor, user, candidate and operator onboarding. |

## 10. Acceptance checklist

- [x] Seven-layer target, thresholds, roles, user stories and technical boundaries documented.
- [x] Non-functional requirements, diagrams, phase gates, risks and document map included.
- [x] Existing docs explicitly mapped and historic requirements baseline identified.
- [x] No mainnet deployment or real funds; tools are candidate integrations.
- [ ] CI build, tests and lint executed successfully on GitHub Actions.
- [ ] Testnet deployment and independent legal/privacy/security reviews: **not done; separately gated**.
