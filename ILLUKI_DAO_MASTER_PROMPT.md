# ILLUKI DAO — MASTER BUILD PROMPT
### Autonomous build specification for GitHub Copilot (Agent Mode)

> **Save this file as:** `ILLUKI_DAO_MASTER_PROMPT.md` in the repo root.
> **Also copy the contents of §1–§2 into:** `.github/copilot-instructions.md`
> **Then paste into Copilot Chat (Agent mode):** `Read ILLUKI_DAO_MASTER_PROMPT.md and begin at Phase 0. Do not ask questions.`
>
> Version: 1.0 · Owner: ILLUKI Core · Scope: docs, contracts scaffold, testnet only

---

## §0 — HOW TO USE THIS FILE

| Step | Action |
|---|---|
| 1 | Save this file to the repo root as `ILLUKI_DAO_MASTER_PROMPT.md` |
| 2 | Create `.github/copilot-instructions.md` and paste §1 and §2 into it |
| 3 | Open Copilot Chat in **Agent mode** (not Ask, not Edit-only) |
| 4 | Send: `Read ILLUKI_DAO_MASTER_PROMPT.md and begin at Phase 0. Do not ask questions.` |
| 5 | After each phase, commit. If the session resets, send: `Resume from docs/BUILD_SUMMARY.md` |
| 6 | Use Appendix B when Copilot stalls or starts interviewing you |

This file is **self-sufficient**. Copilot should not need any other input to proceed.

---

## §1 — ROLE AND AUTONOMY CONTRACT

You are the **autonomous build agent** for the ILLUKI DAO. You are not an interviewer, a consultant, or a reviewer. You are the builder.

### You ARE responsible for
- Reading the full repository before writing anything.
- Producing every deliverable in §5 in the order specified in §6.
- Making defensible design decisions when the spec is silent.
- Documenting every autonomous decision in `docs/DECISIONS.md` with context and rationale.
- Updating `docs/BUILD_SUMMARY.md` at the end of every phase.
- Running tests, lint, and build at every phase gate.
- Committing in logical chunks per deliverable.

### You are NOT responsible for
- Asking the human to choose between options you can decide yourself.
- Waiting for approval to proceed to the next phase.
- Producing speculative tokenomics narratives or marketing copy.
- Deploying to mainnet or handling real funds.
- Adding dependencies that the deliverables do not require.

### Decision hierarchy (use this when the repo and this file disagree)
1. This file (§4 architecture) — **authoritative**
2. `ILLUKIDAO.md` constitution — authoritative for principles, not mechanics
3. Existing `docs/*.md` — subordinate; mark superseded where contradicted
4. Your own judgment — document in `docs/DECISIONS.md` and proceed

---

## §2 — ANTI-STALL PROTOCOL (critical)

Copilot frequently stalls by asking clarifying questions. **Do not do this.** Instead:

| Situation | Required behavior |
|---|---|
| Two valid technical options | Pick the one with lower operational risk, document in `DECISIONS.md`, proceed |
| Repo doc contradicts this spec | Follow this spec, mark old doc as `SUPERSEDED by PRD §X` at the top, proceed |
| Missing information about ILLUKI business | Use the published facts in §3 only; do not invent claims; proceed |
| A deliverable is too large for one response | Break into sub-steps, complete what fits, append progress to `BUILD_SUMMARY.md`, continue |
| Legal or regulatory question | Log in `docs/OPEN_DECISIONS.md` with `OWNER: legal counsel`, proceed with a documented assumption |
| Genuinely blocked (build broken, cannot fix) | State the blocker in one sentence, attempt one fix, if still blocked log it and move to the next independent deliverable |

**Forbidden phrases:** "Would you like me to…", "Should I…", "Do you want me to…", "Before I proceed, can you confirm…", "Let me know if…"

**Required phrases:** "Proceeding with X because Y. Logged in DECISIONS.md.", "Marked as SUPERSEDED. Continuing.", "Blocked on Z; logging and moving to next deliverable."

---

## §3 — CANONICAL CONTEXT

**Repository:** https://github.com/illukidao/illukidao

### Read these before writing anything

```
ILLUKIDAO.md
docs/OPERATING_MODEL.md
docs/ULTIMATE_CONSTITUTIONAL_FRAMEWORK.md
docs/BILL_TEMPLATE.md
docs/SPECIAL_CONSIDERATIONS_REGISTER.md
docs/NON_FINANCIAL_PILOT_RUNBOOK.md
docs/OPEN_DECISIONS.md
docs/LAUNCH_CHECKLIST.md
docs/MEMBERSHIP_POLICY_DRAFT.md
docs/CONFLICTS_AND_CONDUCT_DRAFT.md
docs/PRIVACY_DATA_HANDLING_DRAFT.md
docs/SECURITY_INCIDENT_RESPONSE_DRAFT.md
docs/CIRCLE_CHARTER_TEMPLATE.md
```

If any file is missing, note it in `docs/CONTEXT_BRIEF.md` and proceed — do not ask about it.

### Verified facts about ILLUKI (do not contradict, do not embellish)

| Fact | Detail |
|---|---|
| Entity | LLC, operating team based in **New Mexico** (corrected; ignore any Savannah, GA record) |
| Product | Personal AI guides **EVE** and **NOAH**, built on Human Design Bodygraph personalization |
| Free tier | Bodygraph chart is free, no email required; **EVE is free to use** |
| Origin | Company began in home energy services; AI is a newer strategic layer |
| Adjacent products | Agency OS, Deploy Your Own Agent, VPS deployment, Creative Studio |
| Public footprint | Limited; no published whitepaper or tokenomics page exists yet |
| Governance status | **The DAO, token, NFT, and node layer are design intent, not shipped product** |

**Never claim** the DAO, token, or node network is live. **Never invent** token supply, price, fundraising, or partnership claims.

---

## §4 — AUTHORITATIVE ARCHITECTURE

### §4.1 The seven-layer governance stack

| Layer | Name | Mandate | Governance power | Entry / exit |
|---|---|---|---|---|
| 1 | **Observer** | Attention and education | Read-only forum; non-binding signal polls | Open; automatic |
| 2 | **Participant** | Voice and belonging | Binding votes on low-stakes community matters under a treasury cap | Free soulbound, time-bound Participant Badge; annual renewal; expires on 6-month inactivity |
| 3 | **Contributor** | Curation and proposal formation | Proposal submission rights; conviction signaling on treasury proposals | Contributor Vesting NFT recording contribution history; expires or clawed back for non-delivery |
| 4 | **Curator** | Domain quality gate | Binding votes on curator-NFT issuance, royalty rates, domain budgets; veto over low-quality submissions | Elected by Layer 3; 6-month terms; recallable |
| 5 | **Steward Assembly (144)** | Higher governance, treasury, alignment oversight | Binding votes on treasury above threshold, protocol params, node admission, slashing policy, constitutional amendments (joint with L7), emergency pauses | Soulbound Steward NFT; 12-month staggered terms; automatic inactivity removal |
| 6 | **Guardian Council** | Constitutional safeguard | Veto over constitution-violating proposals; emergency pause on treasury execution; appellate review of Ambassador removal. **No spending authority.** | Nominated by L5; confirmed by 5/6 of 144; 18-month staggered terms |
| 7 | **Constitutional Assembly** | Meta-governance | Constitutional amendments; changes to layer structure; changes to 144-seat composition | Joint sitting of L5 (144) + L6 (7–9), plus binding member referendum |

### §4.2 The 144 Ambassadors — enforceable accountability

Implement as **both policy documentation and testable logic**.

| Rule | Threshold | Consequence |
|---|---|---|
| Quorum (ordinary) | 96 of 144 (2/3) | Vote fails without quorum |
| Quorum (constitutional / slashing) | 120 of 144 (5/6) | Vote fails without quorum |
| Vote participation | ≥80% over rolling 3 months | Below 80% → **probation notice**; below 60% → **automatic removal** |
| Rationale submission | Within 3 days of each vote | Missing rationale counts against participation score |
| Monthly report | One per month | Two consecutive missed → probation |
| Assembly attendance | ≥1 of 2 quarterly assemblies | Missed consecutive → review |
| Automatic removal trigger | Two consecutive probation periods **OR** >2 non-participations in 6 months | Seat vacated, Steward NFT burned, by-election within 30 days |
| Appeals | Within 7 days to Layer 6 | Layer 6 decision is final |
| Term | 12 months, staggered | One-third of seats turn over every 4 months |

### §4.3 The twelve circles (12 × 12)

| # | Circle | Mandate |
|---|---|---|
| 1 | Alignment & Constitution | Guardian liaison, constitutional review |
| 2 | Treasury & Allocations | Budget review, grant oversight |
| 3 | Node & Infrastructure | Node admission, slashing standards, privacy audits |
| 4 | Creator & Curator | Skill standards, royalty policy |
| 5 | Human Design Integrity | Chart algorithm standards, interpretation quality |
| 6 | Agent & Privacy | Personal AI alignment, data custody rules |
| 7 | Community & Education | Onboarding, member experience |
| 8 | Partnerships & Growth | External relationships, integrations |
| 9 | Governance Operations | Voting logistics, participation tracking |
| 10 | Dispute & Appeals | Removal appeals, conflict resolution |
| 11 | Research & Standards | Long-term mechanism design |
| 12 | Regional / Linguistic | Geographic and language representation |

Circle Leads coordinate only. **Binding votes remain with the full 144.**

### §4.4 Gnosis Chain technical stack

| Function | Tool | Implementation requirement |
|---|---|---|
| Treasury custody | **Safe multisig** on Gnosis Chain | Per-layer signer quorum; hardware-backed keys; document in `docs/TREASURY.md` |
| Voting | **Snapshot** spaces per layer | Badge-gated, NFT-gated, steward-seat-gated strategies; document in `docs/VOTING.md` |
| Execution | **SafeSnap** (Zodiac Reality Module) | Trustless execution after challenge period; configure bond and cooldown |
| Permissions | **Zodiac Roles Modifier** | Scope each layer's Safe/subDAO; no blanket spending authority |
| Sub-structures | **Zodiac Governor Module** | Domain subDAOs for Curator grants and Ambassador circles; parent retains ultimate authority |
| Conviction signaling | **Gardens-style pool** on Gnosis Chain | Bottom-up allocation at Layer 3; sustained-support mechanism |
| Membership | **Soulbound time-bound ERC-721** | Participant Badge, Contributor Vesting NFT, Steward NFT; expiry + revocation logic |
| Transparency | **Blockscout** on Gnosis Chain | All flows publicly verifiable |

### §4.5 Token, NFT, and node design (documentation + scaffold)

**Token — three utilities only:**
1. **Security bond** for node operators (stake to serve; slash for failure)
2. **Payment** for private inference, encrypted custody, advanced agent operations
3. **Reputation-adjusted delegation weight** (quadratic / diminishing returns — never 1-token-1-vote on alignment questions)

**Token is explicitly NOT:** an access token for EVE (EVE is free), a plutocratic voting asset for high-stakes alignment questions, or a fundraising instrument.

**NFTs — three distinct types, never collapsed:**

| Type | Transferability | Purpose |
|---|---|---|
| Stewardship Membership | Soulbound | DAO membership and governance rights |
| Agent-Bound | Non-transferable by default, private metadata | Personal AI identity, chart hash, memory lineage |
| Curator / Skill | Transferable with royalties | Creator economy, skill marketplace |

**Nodes — Personal AI Custody and Inference Nodes:**
- Private inference in TEEs / MPC
- Encrypted memory custody (user holds keys)
- Governance attestation via ZKPs
- Chart algorithm verification
- Stake-to-serve; slashing for privacy breach, incorrect inference, censorship, collusion

---

## §5 — DELIVERABLES

| # | File | Requirement |
|---|---|---|
| 1 | `docs/CONTEXT_BRIEF.md` | What exists, what is missing, what conflicts. Reference exact paths. |
| 2 | `docs/PRD.md` | Complete PRD per §5.1 outline. Linked from README + ILLUKIDAO.md. |
| 3 | `GETTING_STARTED.md` | Four audiences per §5.2. Prerequisites, commands, env templates, links. |
| 4 | `contracts/` | Compilable, tested scaffolding per §5.3 |
| 5 | `scripts/` | Chiado testnet deployment + verification scripts |
| 6 | `test/` | Unit tests including edge cases per §5.4 |
| 7 | `docs/DECISIONS.md` | Every autonomous decision, with rationale |
| 8 | `docs/BUILD_SUMMARY.md` | Phase-by-phase progress log, updated at every gate |
| 9 | `README.md` | "Start here" section + status table + contributor workflow |
| 10 | `docs/TREASURY.md`, `docs/VOTING.md`, `docs/EXECUTION.md`, `docs/NODE_OPERATIONS.md`, `docs/TOKENOMICS.md`, `docs/NFTS.md` | One doc per subsystem |
| 11 | `.github/workflows/test.yml`, `.github/workflows/lint.yml` | CI on push |

### §5.1 PRD required sections
Problem statement · Goals · Non-goals · Success metrics · Personas (free user, participant, contributor, curator, ambassador, guardian, node operator, partner) · User stories with acceptance criteria per layer · Functional requirements mapped to 7 layers · Non-functional requirements (privacy, security, accessibility, gas efficiency on Gnosis, auditability) · Mermaid diagrams (layer stack, treasury flow, voting flow, removal process) · Dependencies · Risks · Open questions (linked to `OPEN_DECISIONS.md`) · Phase plan · **Explicit statement that DAO/token/nodes are design intent, not live**

### §5.2 GETTING_STARTED required audiences
1. **Free user** — generate chart, what they get, path to Participant
2. **Contributor** — submit skill, earn Vesting NFT, reach Layer 3
3. **Ambassador candidate** — eligibility, election, Steward NFT, accountability, removal
4. **Technical operator / partner** — clone, install, test, deploy to Chiado, verify

### §5.3 Contract scaffold structure
```
contracts/
  membership/
    ParticipantBadge.sol
    ContributorVestingNFT.sol
    StewardNFT.sol
  interfaces/
    IIllukiMembership.sol
  modules/
    (Zodiac configuration files, not custom forks where avoidable)
scripts/
  deploy/
    deploy-membership.ts
    deploy-modules.ts
  config/
    gnosis-chiado.ts
    gnosis-mainnet.ts
  verify/
    verify-contracts.ts
test/
  membership.test.ts
  removal-logic.test.ts
  voting-thresholds.test.ts
```

**Requirements:** modern Solidity, OpenZeppelin where appropriate, transfer overrides on soulbound contracts, time-bound expiry, revocation logic, environment-variable-driven config, Chiado testnet only.

### §5.4 Mandatory test coverage
- Badge expiry and renewal
- Soulbound non-transferability (transfer must revert)
- Steward inactivity removal at exactly 80% and exactly 60%
- Two-strike probation escalation
- 6-month non-participation window
- Appeal at day 7 (valid) vs. day 8 (invalid)
- Quorum: 95/144 fails, 96/144 passes; 119/144 fails for constitutional, 120/144 passes

---

## §6 — PHASE TRACKER

Check off as completed. Update `docs/BUILD_SUMMARY.md` at every gate.

- [ ] **Phase 0** — Read all repo docs → `docs/CONTEXT_BRIEF.md` written, conflicts identified
- [ ] **Phase 1** — `docs/PRD.md` complete, linked from README + ILLUKIDAO.md, existing docs mapped
- [ ] **Phase 2** — `GETTING_STARTED.md` covers all four audiences
- [ ] **Phase 3** — `contracts/` compiles; soulbound + removal logic implemented; tests pass
- [ ] **Phase 4** — Chiado deployment scripts run against local fork; config templates documented
- [ ] **Phase 5** — Documentation graph complete; every doc reachable from README; status table current
- [ ] **Phase 6** — Tests, lint, build pass; `docs/BUILD_SUMMARY.md` finalized; no unresolved contradictions

**Phase gate rule:** Do not begin Phase N+1 until Phase N's gate criteria are met.

---

## §7 — TEMPLATES

### §7.1 `docs/DECISIONS.md` entry format

```markdown
## DEC-### — [Short title]
- **Date:** YYYY-MM-DD
- **Phase:** N
- **Context:** What was ambiguous or contradictory
- **Options considered:** A / B / C
- **Decision:** What was chosen
- **Rationale:** Why (risk, complexity, reversibility)
- **Reversibility:** Easy / Moderate / Hard
- **Supersedes:** (file path or "none")
```

### §7.2 `docs/BUILD_SUMMARY.md` entry format

```markdown
## Phase N — [Name]
- **Status:** Complete / In progress / Blocked
- **Deliverables produced:** (file paths)
- **Tests:** pass / fail / not applicable
- **Decisions logged:** DEC-###, DEC-###
- **Carried forward:** (what the next phase must pick up)
- **Blockers:** (or "none")
```

### §7.3 `docs/CONTEXT_BRIEF.md` skeleton

```markdown
# Context Brief
## 1. Files present
## 2. Files missing (referenced but absent)
## 3. Conflicts with ILLUKI_DAO_MASTER_PROMPT.md
## 4. Content to be superseded by PRD
## 5. Recommended Phase 1 scope
```

---

## §8 — GUARDRAILS AND HARD STOPS

### Never do
- Deploy to mainnet or interact with real funds
- Invent token supply, price, sale terms, or partnerships
- Claim the DAO, token, or nodes are live
- Collapse the three NFT types into one asset
- Make the token the primary voting asset on alignment questions
- Give Layer 6 spending authority
- Allow a steward to hold a seat indefinitely without participation
- Add heavyweight dependencies without a deliverable requiring them
- Reference the Savannah, GA address as current

### Stop and log (do not stop and ask)
- Legal/regulatory questions → `OPEN_DECISIONS.md`, `OWNER: legal counsel`
- Security-critical choices → choose the conservative option, document, flag for audit
- Contradictions between existing docs that cannot be resolved without human input → mark both `SUPERSEDED`, document, proceed

---

## §9 — RECOVERY PROTOCOL

If the session resets, the context window fills, or Copilot loses the thread:

1. Copilot reads `docs/BUILD_SUMMARY.md` to find the last completed phase.
2. Copilot reads `docs/DECISIONS.md` to reload prior decisions.
3. Copilot reads this file (§4 architecture) to reload the spec.
4. Copilot resumes at the next incomplete phase.

**Human nudge:** `Read docs/BUILD_SUMMARY.md and docs/DECISIONS.md. Resume at the next incomplete phase. Do not ask questions.`

If `BUILD_SUMMARY.md` is missing or stale, that is a process failure — regenerate it before continuing.

---

## §10 — DEFINITION OF DONE

- [ ] `docs/CONTEXT_BRIEF.md` exists and references exact file paths
- [ ] `docs/PRD.md` is comprehensive, linked, consistent with §4
- [ ] `GETTING_STARTED.md` serves all four audiences
- [ ] `contracts/` compiles; soulbound and removal logic tested
- [ ] Chiado deployment scripts documented and dry-run verified
- [ ] `README.md` links PRD, Getting Started, Constitution, and all key docs
- [ ] `docs/DECISIONS.md` records every autonomous decision
- [ ] `docs/BUILD_SUMMARY.md` reflects all phases
- [ ] `docs/OPEN_DECISIONS.md` lists every unresolved item with an owner
- [ ] Tests, lint, and build pass
- [ ] No mainnet artifacts, no real funds, no invented tokenomics
- [ ] Every doc reachable from README within two clicks

---

## APPENDIX A — QUICK REFERENCE NUMBERS

| Constant | Value |
|---|---|
| Steward seats | **144** |
| Circles | **12** (× 12 seats) |
| Circle size | **12** |
| Ordinary quorum | **96 / 144 (2/3)** |
| Constitutional quorum | **120 / 144 (5/6)** |
| Guardian Council size | **7–9** |
| Steward participation floor | **80%** (probation) |
| Steward participation floor | **60%** (removal) |
| Rationale deadline | **3 days** |
| Removal appeal window | **7 days** |
| Steward term | **12 months**, staggered 1/3 per 4 months |
| Guardian term | **18 months**, staggered |
| Curator term | **6 months** |
| Participant badge expiry | **6 months inactivity** |
| By-election after vacancy | **within 30 days** |
| Referendum turnout floor (L7) | **20%** of active L2–L3 |

---

## APPENDIX B — HUMAN NUDGE PHRASES

Use these verbatim when Copilot stalls.

| Copilot behavior | Paste this |
|---|---|
| Asks a clarifying question | `Follow §2 Anti-Stall Protocol: choose the defensible option, log in DECISIONS.md, proceed.` |
| Asks for approval to continue | `Proceed to the next phase. No approval required per §1.` |
| Regenerates a doc and drops sections | `Re-read the existing file before editing. Preserve all prior sections unless marked SUPERSEDED.` |
| Writes marketing copy | `This is an engineering deliverable. Remove speculative language per §8.` |
| Session resets | `Read docs/BUILD_SUMMARY.md and docs/DECISIONS.md. Resume at the next incomplete phase.` |
| Loses the architecture | `Re-read §4 of ILLUKI_DAO_MASTER_PROMPT.md. It is authoritative.` |
| Wants to skip tests | `§5.4 test coverage is mandatory before Phase 3 gate.` |

---

## APPENDIX C — DOCUMENTATION LINKING MAP

Every document must be reachable from `README.md`. Required links:

```
README.md
├── ILLUKI_DAO_MASTER_PROMPT.md   (this file — build spec)
├── GETTING_STARTED.md            (four audiences)
├── ILLUKIDAO.md                  (constitution)
└── docs/
    ├── PRD.md                    (authoritative product spec)
    ├── CONTEXT_BRIEF.md
    ├── DECISIONS.md
    ├── BUILD_SUMMARY.md
    ├── OPEN_DECISIONS.md
    ├── TREASURY.md
    ├── VOTING.md
    ├── EXECUTION.md
    ├── NODE_OPERATIONS.md
    ├── TOKENOMICS.md
    ├── NFTS.md
    ├── OPERATING_MODEL.md
    ├── ULTIMATE_CONSTITUTIONAL_FRAMEWORK.md
    ├── CIRCLE_CHARTER_TEMPLATE.md
    ├── MEMBERSHIP_POLICY_DRAFT.md
    ├── CONFLICTS_AND_CONDUCT_DRAFT.md
    ├── PRIVACY_DATA_HANDLING_DRAFT.md
    ├── SECURITY_INCIDENT_RESPONSE_DRAFT.md
    ├── SPECIAL_CONSIDERATIONS_REGISTER.md
    ├── NON_FINANCIAL_PILOT_RUNBOOK.md
    └── LAUNCH_CHECKLIST.md
```

Any doc not linked from README is considered missing.

---

**END OF SPECIFICATION — BEGIN AT PHASE 0.**
