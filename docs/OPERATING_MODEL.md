# Operating model and status boundaries

**Status: proposed operating guidance; not ratified.** This document describes a safe way to advance the DAO design. It does not create membership, appoint people, grant authority, authorize spending, or approve deployment.

## The four status stages

| Stage | What it means | What it does not mean |
| --- | --- | --- |
| Design | Drafts, issue discussions, research, and proposed rules are being developed | No binding authority, treasury, membership, or on-chain execution |
| Pilot | A bounded, time-limited, reversible exercise has an explicit written scope, accountable sponsor, safeguards, and review | No production authority or implied continuation |
| Ratified | The constitution and applicable policies have passed the explicitly documented founding process | Not proof of legal formation, security, or technical deployment |
| Operational | Specific, reviewed functions are active with evidence, accountable operators, and monitoring | Not blanket authorization beyond the stated scope |

A status change needs a dated record, the authorized process, the evidence reviewed, unresolved limitations, and the accountable role. Never infer a stage from activity or repository appearance alone.

## Work streams and sequence

1. **Constitution and legitimacy:** resolve open decisions, define ratification authority and process, and obtain appropriate legal and accessibility review.
2. **Policy and accountability:** complete membership, privacy, conflicts, conduct, appeals, records, and incident-response policies.
3. **Non-financial pilot:** test onboarding, discussion, proposal intake, eligibility, tally/recount, and appeals without custody of material funds.
4. **Treasury and technical design:** only after earlier gates, evaluate custody, voting, permissions, and execution tools; publish threat model, independent review, recovery plans, and test evidence.
5. **Bounded production:** enable only a narrowly scoped, explicitly approved function; monitor, report, and review it against its sunset and rollback conditions.
6. **Expansion:** repeat the gate process for each new authority or material increase in scope. A working pilot is not automatic approval to scale.

The sequence is a planning recommendation, not a calendar promise. A failed gate means pause, remediate, or abandon the proposed function.

## Minimum decision record

Every consequential decision should identify: a stable ID; exact question; authority and rule; status (binding/advisory); eligible denominator; quorum and threshold; conflicts and recusals; rationale and dissent; budget and limits; challenge/appeal route; execution conditions; evidence; review date; and sunset or renewal. Use the [decision record template](DECISION_RECORD_TEMPLATE.md).

## Responsibility separation

Where practical, keep proposal sponsorship, eligibility administration, review, vote tallying, treasury custody, execution, and independent audit in distinct hands. If a small founding group makes separation impractical, document the exception, compensating controls, expiry, and independent review before any consequential action.

No individual or group should be able to unilaterally propose, approve, execute, and conceal a material treasury action. Credentials and keys must never be stored in this repository or issue tracker.

## Stop conditions

Pause the affected work if authority is unclear; eligibility or tally cannot be reproduced; a conflict is undisclosed; a security or privacy incident is active; a required review is missing; a proposal payload differs materially from the approved version; a challenge is unresolved; or evidence needed for a launch gate is unavailable. Record a safe summary, owner, and conditions for resuming.
