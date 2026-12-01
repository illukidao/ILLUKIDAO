# NFT design

**Status:** design/specification; no NFT contract or minting service is active beyond the membership scaffold.

## Three distinct NFT classes

| Class | Purpose | Transferability | Public metadata limit |
| --- | --- | --- | --- |
| Stewardship Membership | Participant, Contributor and Steward eligibility/role history | Soulbound/non-transferable | Role, term, status; no biography, personal AI memory or private chart |
| Agent-Bound | Agent-specific private custody/attestation reference | Bound to authorized agent/operator relationship; mechanism TBD | Private or encrypted pointer only; never private memory/content |
| Curator/Skill | Transferable domain skill or quality credential with royalty policy | Transferable under approved, royalty-compatible rules | Public skill/domain terms and attributable work reference only |

The `ParticipantBadge`, `ContributorVestingNFT`, and `StewardNFT` contracts implement only the Stewardship Membership class. The Agent-Bound and Curator/Skill classes require separate privacy, attribution, transfer, royalty and legal review.

## Soulbound rules

- ERC-721 token ID is a credential identifier, not an investment or vote share.
- Override approvals/transfers and block recipient changes; issuer and revoker roles can mint, renew or revoke by explicit policy.
- Expiry is checkable from contract state and in user-facing UI; expired credentials must not count as eligible.
- Revocation/burn preserves the reason code policy but avoids public personal data.
- Non-wallet participation is documented as an equivalent off-chain/assisted route; it does not weaken privacy or audit requirements.

## Metadata

Do not publish birth chart, private conversation, wallet identity correlation, health, location, government documents or governance rationale that could expose vulnerability. Use IPFS/hosted private metadata only after availability, deletion, pinning and access review. Private metadata should not become a claim of verified intelligence or authority.
