# ILLUKI DAO — Project Requirements Document

**Status: Draft for discussion — derived from the ILLUKI DAO design blueprint; not approved, ratified, legally reviewed, or operational.**  
**Document purpose:** Translate [`ILLUKIDAO.md`](../ILLUKIDAO.md) from a vision and governance blueprint into a structured set of project requirements, constraints, and acceptance criteria.  
**Authority boundary:** This document records intended design requirements only. It does not create a DAO, membership, decision authority, budget, legal entity, credentials, contracts, or permission to launch.

## 1. Purpose and context

ILLUKI DAO is envisioned as a governance and stewardship system for shared conditions in ILLUKI’s personal-AI ecosystem: alignment commitments, public infrastructure, ecosystem standards, security, and common resources. The source blueprint proposes a layered participation model, delegated decision-making, accountable stewardship, constitutional safeguards, and staged implementation.

This PRD makes that vision testable without treating proposed numbers, roles, mechanisms, or tools as settled decisions. It is a planning baseline for evaluating designs and identifying gaps. Where the source blueprint leaves a question open, this PRD marks it unresolved rather than inventing a decision.

The initial project outcome is a reviewed, internally consistent design and a safe path for validating it. Real-world governance, financial activity, identity collection, credential issuance, and technical execution remain out of scope until separate authority and launch gates are established.

## 2. Problem statement

A governance blueprint can describe compelling principles and structures without specifying how participants will know what to do, how decisions can be verified, how power is constrained, or how the design will be tested. The project needs requirements that connect its vision to observable outcomes and expose unresolved decisions before implementation.

The design must also avoid mistaking repository activity, informal polling, proposed role structures, or a successful simulation for legitimate authority or operational readiness.

## 3. Goals

1. Define the people, capabilities, safeguards, and evidence the proposed governance system needs.
2. Make decision authority, scope, status, and lifecycle legible to participants.
3. Preserve privacy, equitable access, due process, security, and separation of duties as design constraints.
4. Provide acceptance criteria that can be assessed in document review and non-financial simulations.
5. Trace requirements to the source blueprint and open decisions, and keep unresolved choices visible.
6. Sequence future work behind explicit review and authorization gates rather than calendar dates or repository activity.

## 4. Non-goals

This PRD does not:

- Ratify a constitution or establish a founding authority, membership, legal entity, or operating DAO.
- Select legal jurisdiction, eligibility method, voting thresholds, budget caps, or dispute outcomes where these remain open.
- Authorize treasury custody, fundraising, spending, grants, contracts, token issuance, or financial advice.
- Require a blockchain, wallet, NFT, token, identity registry, or named voting/execution product.
- Specify or authorize production software, smart contracts, deployments, credentials, or collection of personal data.
- Claim that proposed roles or the 144-seat assembly, 12 circles, or Guardian Council have been constituted.
- Replace qualified legal, financial, privacy, accessibility, or security review.

## 5. Stakeholders and users

These are anticipated user groups, not claims that members or officeholders currently exist.

| Stakeholder | Need |
| --- | --- |
| Observers and prospective participants | Understand proposals and status; contribute without a wallet or membership prerequisite to public discussion |
| Members, if separately established | Participate through clear eligibility, accessible routes, privacy protections, and reviewable procedures |
| Contributors and domain reviewers | Form proposals and assess work under published, appealable criteria |
| Stewards and working groups, if authorized | Deliberate within bounded mandates, report decisions, disclose conflicts, and remain accountable |
| Guardians or independent reviewers, if authorized | Apply narrow, time-limited safeguards with reasons, review, and appeal |
| Proposal sponsors and administrators | Follow a consistent lifecycle and preserve an auditable record without unilateral control |
| Auditors, researchers, and affected communities | Understand impacts, evidence, limitations, and how to challenge process defects |

## 6. Product principles and constraints

The system shall be designed around personal sovereignty and data minimization; subsidiarity with accountable escalation; least authority and expiry; due process; legible decisions; reversibility; fair access; security before speed; human responsibility; and resistance to capture.

These principles are requirements for evaluation, not proof that any proposed mechanism achieves them. Trade-offs and limitations must be documented. No single participation or reputation metric may be treated as a complete measure of legitimacy or trust.

## 7. Functional requirements

Priority labels: **Must** means essential to a credible design or safe simulation; **Should** means important but may follow the initial design baseline; **Open** means the need is identified but its policy or mechanism must be decided through an authorized process before use.

### 7.1 Status, authority, and scope

- **Must:** Every proposal and decision record state whether it is informational, advisory, binding under an established rule, or executed; identify the authority and scope relied on; and link evidence for any claimed status change.
- **Must:** Public materials distinguish design, pilot, ratified, and operational status. No status is inferred from elapsed time, repository changes, polls, or tool availability.
- **Must:** Every delegated role or decision has an explicit scope, limits, term or expiry, review route, and revocation or appeal process.
- **Must:** A proposal cannot authorize powers, spending, or implementation beyond its cited authority and approved budget.

### 7.2 Proposal and decision lifecycle

- **Must:** A proposal format captures the question, sponsor, affected groups, scope, alternatives including no action, risks, conflicts, budget if applicable, success measures, review date, and failure/closeout plan.
- **Must:** The lifecycle supports intake, accessible discussion, appropriate domain and safeguards review, revision, decision, challenge or appeal, authorized execution where applicable, and post-decision review.
- **Must:** Rules for eligibility, denominator, notice, quorum, threshold, abstentions, invalid participation, recount, challenge, appeal, and timelock are published before a formal decision begins.
- **Must:** Decisions have stable identifiers and records of rationale, evidence, participation totals, recusals, limitations, and follow-up. Sensitive information is excluded or safely summarized.
- **Should:** Related decisions, budgets, and proposals can be linked so scope or spending cannot be fragmented to evade limits.
- **Open:** The authorized decision-making bodies, exact thresholds, eligibility rules, and binding effect require resolution before any binding process.

### 7.3 Participation and access

- **Must:** Public information and advisory input are available without requiring a wallet, token purchase, or disclosure of unnecessary personal information.
- **Must:** Any future formal participation path documents equivalent accessible alternatives, language and accommodation needs, privacy impacts, anti-coercion safeguards, and tally verification.
- **Must:** Eligibility criteria and any anti-Sybil measures are transparent about effectiveness, risks, exclusion, and data collected; an appeal route is provided.
- **Should:** Participation materials use plain language and provide translated or otherwise accessible formats where feasible.
- **Open:** Membership definitions, credential design, privacy-preserving eligibility, and equivalence between digital and non-wallet routes remain unresolved.

### 7.4 Roles, accountability, and due process

- **Must:** Responsibilities for proposing, administering eligibility, reviewing, tallying, custody, execution, and independent verification are separated where practical; overlaps and compensating controls are disclosed.
- **Must:** Conflict disclosures, recusal decisions, conduct expectations, complaint routes, notice, response opportunity, reasoned findings, and proportionate remedies are defined before relevant activity.
- **Must:** Removal, recall, and dispute procedures are reviewable and protect against retaliation, arbitrary automation, and reviewers judging their own decisions where practical.
- **Must:** Automated tools may assist administration but cannot be the sole basis for eligibility, sanctions, slashing, removal, or other consequential judgments.
- **Should:** Accountability reporting includes rationales and participation indicators with context, accommodations, and limitations; metrics are not treated as automatic verdicts.
- **Open:** Final role composition, selection methods, terms, thresholds, and appeal bodies require decisions; figures in the source blueprint are design proposals, not established requirements for operation.

### 7.5 Treasury and execution safeguards

- **Must:** The design separates authorization from custody and execution; no vote alone is represented as moving funds.
- **Must:** Any future action binds execution to the exact approved recipient, amount, scope, and payload; material changes require renewed authorization.
- **Must:** Financial proposals, if ever in scope, state budget availability, caps, milestones, conflicts, reporting, cancellation, and closeout; use staged and reversible commitments where possible.
- **Must:** No treasury, signers, keys, recovery materials, or financial controls are created by this PRD or a documentation merge.
- **Open:** Legal entity, jurisdiction, custody model, budgets, reserves, spending limits, and tool suitability remain undecided and require appropriate independent review.

### 7.6 Privacy, security, and resilience

- **Must:** A proposed process identifies personal and sensitive data, purpose, access, retention, deletion, and risks before collection; default to no collection where not necessary.
- **Must:** No secret keys, credentials, recovery material, or sensitive security details are stored in public project records.
- **Must:** Future technical designs document a threat model, failure modes, incident response, recovery, independent review, and stop conditions before they can be considered for deployment.
- **Must:** A pause is narrow, reasoned, time-limited, independently reviewable, and cannot be used to spend funds or silently decide the underlying dispute.
- **Open:** Data controller responsibilities, applicable jurisdiction, identity/eligibility architecture, incident authority, and security review scope remain to be established.

## 8. Non-functional requirements

| Area | Requirement |
| --- | --- |
| Accessibility | Participation and review must not be designed around a single device, wallet, language, or ability; document testing and known barriers. |
| Privacy | Collect the minimum necessary; state purpose, access, retention, deletion, and residual risk. Avoid public identity requirements by default. |
| Security | Minimize authority, separate duties, prefer reversible actions, and independently review high-impact or irreversible mechanisms. |
| Transparency | Publish rules and non-sensitive evidence before decisions; preserve stable, understandable records and disclose limitations. |
| Auditability | An independent reviewer should be able to reproduce eligibility and tally results from appropriately protected evidence. |
| Fairness and inclusion | Identify affected groups, exclusion risks, conflicts, coercion risks, and accessible challenge routes. |
| Reliability | Define pause, failure, recovery, and closeout behavior; do not treat tool uptime or a successful demo as governance validity. |
| Maintainability | Keep requirements, policies, decision records, and implementation evidence linked and versioned; make changes traceable. |
| Interoperability | Avoid dependence on a named tool until current compatibility, accessibility, security, privacy, legal, and exit considerations are reviewed. |

## 9. Proposed delivery phases and gates

These phases are sequencing recommendations, not authorization or calendar commitments.

1. **Requirements and design baseline:** Review this PRD against the source blueprint; assign unresolved decisions only through an authorized process. **Gate:** scope, assumptions, and open questions are explicit.
2. **Policy and authority design:** Resolve applicable founding questions and obtain required independent reviews. **Gate:** authority, accountability, privacy, access, conflict, and appeal designs are documented; unresolved blockers remain visible.
3. **Non-financial simulation:** Test proposal intake, accessible discussion, eligibility/tally mockups, recounts, challenges, appeals, and records without real membership or authority. **Gate:** independent observers can reproduce results and document failures.
4. **Technical evaluation:** Only after prior gates, assess candidate tools and threat models in non-production environments. **Gate:** compatibility and independent security/privacy review evidence exists; no unresolved critical finding is concealed.
5. **Separately authorized pilot or operation:** Requires its own explicit authority, scope, accountable operators, safeguards, stop conditions, sunset, and review. **Gate:** a dated decision record and evidence authorize only the stated scope.

A failed gate means pause, remediate, redesign, or abandon the proposed function. Completion of a phase never automatically authorizes the next.

## 10. Acceptance criteria for this requirements baseline

This PRD is ready for design review when:

- [ ] Every requirement is distinguishable from a proposal, assumption, or unresolved decision.
- [ ] Requirements trace to the source blueprint or are explicitly identified as safeguards needed to make it testable.
- [ ] The non-goals and status boundaries prevent the document from implying authority or implementation.
- [ ] Each must-have requirement can be assessed through document review, evidence, or a bounded simulation.
- [ ] Privacy, accessibility, security, conflicts, legal questions, affected groups, and failure handling are addressed.
- [ ] Open decisions have not been silently answered; dependencies and blockers are visible.
- [ ] Relevant maintainers and independent reviewers have a documented opportunity to comment; missing reviews are not represented as approval.
- [ ] Links and terminology are checked against the source blueprint and open-decision register.

## 11. Open questions and dependencies

The following remain open and block any claim of ratification or operation:

- Legal/operational entity, jurisdiction, and responsibility of participants and signers (OD-01).
- Eligibility, renewal, privacy, and anti-Sybil approach (OD-02).
- Election, ballot secrecy, recount, and appeal rules (OD-03).
- Budget caps, reserve policy, and spending thresholds (OD-04).
- Current suitability of voting, execution, permission, and credential tools (OD-05).
- Equivalent participation for people unable or unwilling to use public wallets (OD-06).
- Enforceable policy versus aspirational alignment guidance (OD-07).
- Emergency pause scope, expiry, independent review, and restoration (OD-08).

Before a decision is recorded, the item remains unresolved. Deferral requires a reason, accountable owner, and review date or triggering event in the open-decision register.

## 12. Source and traceability

- Primary vision and design source: [`ILLUKIDAO.md`](../ILLUKIDAO.md), including its principles, seven-layer stewardship stack, proposal lifecycle, treasury and privacy safeguards, implementation phases, and open questions.
- Governance status and sequencing: [`docs/OPERATING_MODEL.md`](OPERATING_MODEL.md).
- Unresolved founding questions: [`docs/OPEN_DECISIONS.md`](OPEN_DECISIONS.md), OD-01 through OD-08.
- Future proposal records: [`docs/PROPOSAL_TEMPLATE.md`](PROPOSAL_TEMPLATE.md) and [`docs/DECISION_RECORD_TEMPLATE.md`](DECISION_RECORD_TEMPLATE.md).

This PRD is subordinate to neither a ratified constitution nor an authorized decision: neither is established by this document. If later decisions change the design, update this PRD through documented review and preserve the rationale and traceability.
