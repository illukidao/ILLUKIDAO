# Voting spaces and eligibility strategy

**Status:** strategy design only. No Snapshot space or binding governance process is configured by these docs.

| Layer | Space / strategy concept | Status and safeguards |
| --- | --- | --- |
| L1 Observer | Open poll / public feedback | Non-binding only; label everywhere; no execution. |
| L2 Participant | ERC-721 badge balance at a published snapshot; require badge expiry and revocation validity through the vote rule | Strategy must be independently tested; Snapshot strategies may only read current token balance and may not evaluate custom expiry without a supported strategy. Publish denominator, accessibility and non-wallet route. |
| L3 Contributor | Contributor credential gate plus one-person/one-eligible-vote process | No vote power by holdings; reputation-adjusted/diminishing weighting is not for constitutional alignment. Conviction pool is separate and capped. |
| L4 Curator | Curator role NFT/eligibility snapshot, domain-specific space | Six-month election/term; Layer 3 elects; public conflicts and separate appeal. |
| L5 Steward | Active Steward NFT / authoritative seat registry at snapshot | Must verify one credential per seat, full 144 denominator; ordinary quorum 96; constitutional/slashing quorum and affirmative threshold 120; leave/conflicts follow prepublished rule and never silently shrink denominators. |
| L6 Guardian | Guardian registry and council space | Seven to nine members; threshold/recusal rule must be published; no treasury execution. |
| L7 Constitutional | Joint chamber process plus eligible member referendum | Minimum 30-day notice, public denominator and recount, 20% member turnout concept as in constitution; exact Layer 6 component and approval threshold must be resolved. |

## Requirements for a live space
1. Verify current Snapshot strategy code, network support, indexing, strategy version, block tag and failure behavior; pin addresses/source hashes.
2. Publish proposal ID, eligible population, exact denominator, snapshot block, quorum, approval rule, abstention/recusal treatment, vote window, challenge and recount route before votes.
3. Distinguish binding, advisory and conviction signal. Token balances must not control high-stakes alignment outcomes.
4. Test expired/revoked NFT behavior and duplicate-wallet/Sybil and non-wallet paths. On-chain identity is not proof of one human; document false positives, coercion and privacy risks.
5. Publish aggregate tally and reproducible evidence; do not publish personal chart, inference or identity data.

Dependencies: [OD-02, OD-03, OD-05, OD-06, OD-07](OPEN_DECISIONS.md), `NFTS.md`, `EXECUTION.md`, and `docs/MEMBERSHIP_POLICY_DRAFT.md`.
