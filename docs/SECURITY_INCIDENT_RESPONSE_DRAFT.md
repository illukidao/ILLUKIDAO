# Security incident response — draft runbook

**Status: draft; not an active on-call service.** Do not send secrets or vulnerability details to a public issue. Before any production system is launched, name accountable responders, establish a private reporting route, test the runbook, and obtain independent security review.

## Goals

Protect people and assets, contain ongoing harm, preserve decision integrity, communicate accurately, and learn without exposing sensitive data. Incident response does not itself authorize spending, contract upgrades, or changes outside pre-approved emergency powers.

## Severity and escalation (proposed)

- **Critical:** suspected loss or compromise of control over funds, signing authority, member data, or production systems; active unauthorized execution; or credible imminent harm. Use the designated private emergency route immediately.
- **High:** a confirmed or credible exploitable weakness or privacy exposure with material impact, but no confirmed active loss. Escalate promptly to the security lead and affected system owner.
- **Moderate / low:** limited-impact issue, near miss, or control weakness with no evidence of active exploitation. Log privately as appropriate, assign an owner and due date, and track remediation.

Severity is provisional until qualified responders assess impact. Do not include exploit instructions or sensitive indicators in public reports.

## Response stages

1. **Receive and acknowledge:** record time, reporter contact preference, affected service, and a safe initial description. Protect reporter identity and avoid demanding unnecessary details.
2. **Triage:** assign an incident lead without conflicts; determine scope, urgency, safety, and whether legal/privacy obligations may apply. Preserve evidence in a restricted location.
3. **Contain:** use only pre-authorized, least-impact measures. For a pause, follow the applicable written authority, scope, expiry, notice, and review rules. If authority is unclear, escalate rather than improvise.
4. **Assess and remediate:** engage independent qualified experts where needed; document decisions and test fixes in a safe environment. Do not make irreversible changes without the required approvals.
5. **Communicate:** provide timely, factual updates to affected people through a safe channel; distinguish confirmed facts from unknowns. Obtain qualified advice on notification duties.
6. **Recover:** verify integrity and access controls before resuming; document who authorized restoration and what checks passed.
7. **Review:** publish a redacted post-incident summary, impact, timeline at suitable granularity, remediation, remaining risk, and follow-up owner. Do not expose personal data or details that enable exploitation.

## Minimum incident record

Use a restricted incident ID, timestamps, severity and changes, decision authority, affected services/data, containment actions, evidence custodian, communications, approvals, recovery checks, unresolved risks, and review date. Public summaries should omit secrets, personal details, and exploit-enabling specifics.

## Required before launch

- [ ] Named primary and backup responders with conflict and succession handling.
- [ ] Private reporting and escalation route tested.
- [ ] Pre-authorized containment actions and limits documented.
- [ ] Privacy, legal, communications, evidence, and recovery procedures reviewed.
- [ ] Tabletop exercise completed; gaps assigned and retested.
- [ ] Independent security assessment and remediation evidence recorded.

This runbook does not define contract-specific steps. Those require system-specific design, testing, and independent review before deployment.
