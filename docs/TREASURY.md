# Treasury custody and controls

**Status: proposed configuration, not an existing Safe or authorization to hold/spend funds.** No signer list or address is assigned here.

## Gnosis Chain Safe policy
- Use a Safe multisig on Gnosis Chain only after entity, signer, key recovery, and legal reviews. Test on Chiado first; this repo does not deploy a Safe.
- Signers use hardware-backed keys, separate devices and recovery plans. Publish roles and threshold, not keys or recovery data. Define signer succession, compromise revocation and annual review.
- Safe threshold is a policy decision; set it by budget and risk, not by convenience. Layer-specific signers/approvals must not imply Layer 6 spending power. Guardian has no spending authority.
- Separate treasury, voting, accounting, proposal sponsorship and execution. Keep operational, grant and security reserves separate if justified. Use an approved annual budget and aggregate related spend to prevent cap evasion.
- Enable only reviewed Zodiac Roles Modifier scopes; deny arbitrary calls, delegatecall, signer replacement, module changes and unbounded approvals unless separately authorized and reviewed. Expire every delegated permission.
- Publish monthly statements, quarterly reconciliations, grant milestones and closeouts. Link transaction hashes and receipts to proposal IDs; use Blockscout for public verification.
- No spending on this scaffold. The Chiado chain is a public test network; use disposable keys and valueless test tokens only.

## Proposed separation of duties

| Function | Proposed authority | Limit |
| --- | --- | --- |
| Low-risk approved category | Layer 2 eligible badge voters | Pre-approved annual cap required; no cap is set here. |
| Contributor/domain pool | Layer 3–4 scoped decision | Segregated cap and term; cannot access general Safe. |
| Material allocations, parameters, node admission/slashing policy | Layer 5 chamber | 96/144 ordinary; 120/144 constitutional/slashing. Vote is not transfer. |
| Constitutional pause / appeal | Layer 6 | No spending, recipient changes or policy substitution. |
| Exact approved payload | SafeSnap/Reality challenge and configured Safe | Independent payload simulation and delay; challenge bond/cooldown must be selected by approved policy. |

## Before any live treasury

Resolve [OD-01, OD-04, OD-05, OD-08](OPEN_DECISIONS.md); approve signer threshold, key recovery and budget; complete independent threat model, Safe/module permission review, rehearsal, incident runbook, accounting setup and legal review. See `EXECUTION.md`, `LAUNCH_CHECKLIST.md`, and the [Blockscout explorer](https://gnosis-chiado.blockscout.com/) for the Chiado candidate only.
