# Getting Started

**Status:** testnet-only development guide. It does not create membership, ratification, authority, treasury funds, credentials, or production eligibility.

## Choose your path

- **Free user / prospective Participant:** chart is free; governance badges do not unlock EVE. Read the constitution, participant draft policy, and privacy draft.
- **Contributor:** submit reviewed work; earn only a time-bound, revocable Contributor Vesting NFT after a published, independently reviewable process. No compensation or voting equity is implied.
- **Ambassador candidate:** meet separately authorized eligibility; obtain a Steward NFT; accept 12-month staggered term, 96/144 or 120/144 vote rules, reporting/rationale/attendance duties, probation, appeal and by-election terms.
- **Technical operator / partner:** clone and test the scaffold; deploy only disposable contracts to Gnosis Chiado. Mainnet is blocked.

## Prerequisites

| Audience | Prerequisites |
| --- | --- |
| Everyone | Git, a browser, and ability to read public docs; no wallet is needed to read or contribute documentation |
| Free user / Participant | Approved eligibility route, privacy notice and accessible alternative before enrollment |
| Contributor | Published contribution rubric, conflict disclosure, accessible proposal/appeal route |
| Ambassador candidate | Published election rules, eligibility denominator, 12-circle assignment process and Guardian appeal route |
| Technical operator | Node.js 20+, npm 10+, Git, a disposable Chiado wallet, test xDAI only |

## Free user and chart access

1. Read [ILLUKIDAO.md](ILLUKIDAO.md) and [EVE policy concepts](docs/PRIVACY_DATA_HANDLING_DRAFT.md).
2. Generate a chart through the future public EVE service. Do not send private memory or chart data to this repository.
3. EVE remains free and is not access-gated by a token or NFT.
4. To become a Participant, wait for and follow an authorized enrollment process. The Participant Badge is free, soulbound, renewable, revocable and time-bound; this repository has not opened enrollment.

## Contributor path

1. Read [Membership policy draft](docs/MEMBERSHIP_POLICY_DRAFT.md), [Proposal template](docs/PROPOSAL_TEMPLATE.md), [PRD](docs/PRD.md), and [Conflicts/Conduct draft](docs/CONFLICTS_AND_CONDUCT_DRAFT.md).
2. Submit a skill or contribution to the published review process; provide only necessary public evidence.
3. A contribution must be independently or peer reviewed. Appeal unsuitable decisions through the published route.
4. If approved, an operator may issue the Contributor Vesting NFT with expiry/revocation metadata. It records contribution history only; it is not compensation, voting equity or a transferable asset.
5. Earning a credential does not automatically create Layer 4 curator authority or treasury budget authority.

## Ambassador candidate path

1. Confirm the chamber is authorized, the 144 seats are published and election eligibility is open. This repository does not constitute eligibility or election.
2. Review the 12 circles and choose or be assigned a circle remit. Circles coordinate; they do not replace the full 144-seat vote.
3. Campaign or submit without buying votes or seats. Avoid coercion, undisclosed advocacy and excessive identity disclosure.
4. If elected, receive a soulbound, revocable Steward NFT for the 12-month staggered term; acceptance means agreeing to accountability duties.
5. Track 80% rolling participation, rationale deadlines, monthly reports and quarterly assembly attendance. Probation below 80%, removal trigger below 60%, and other removal triggers remain subject to a challenge/apppal process.
6. Appeal a removal trigger to Layer 6 within 7 days. A Guardian decision is final under the approved process; no automatic burn or key change occurs before the applicable appeal window closes.

## Technical installation

```bash
git clone https://github.com/illukidao/ILLUKIDAO.git
cd ILLUKIDAO
npm install
npm test
npm run compile
npm run lint
```

Create a disposable test account and RPC credential; never use a funded production key.

```bash
cp .env.example .env
```

Minimum environment variables:

```dotenv
NETWORK=chiado
GNOSIS_CHIADO_RPC_URL=https://rpc.chiadochain.net
CHIADO_DEPLOYER_PRIVATE_KEY=0xYOUR_DISPOSABLE_TEST_KEY
GNOSISSCAN_API_KEY=your_optional_blockscout_api_key
PRIVATE_DATA_HASH_SECRET=unused_placeholder_not_a_key
```

No mainnet RPC or private key is accepted by the deploy script. The `.env.example` and config must remain free of real secrets.

## Commands

```bash
npm run compile
npm test
npm run lint
npm run deploy:membership:dry-run
npm run deploy:membership -- --network chiado
npm run verify:chiado -- --network chiado
```

- `compile` and `test` have no network or funds dependency.
- Dry run validates chain and deployer configuration before broadcasting.
- The deployment command is testnet-only and will reject chain ID values other than 10200.
- Verification uses source and constructor values; never log private keys or secret RPC credentials.

## Environment and network config

- Gnosis Chiado: chain ID `10200`, testnet.
- Gnosis mainnet: chain ID `100`, documented only and deployment blocked.
- Use disposable test ETH/xDAI and public test contract addresses. No real funds.

See [`config/gnosis-chiado.ts`](config/gnosis-chiado.ts), [`config/gnosis-mainnet.ts`](config/gnosis-mainnet.ts), [`scripts/deploy/deploy-membership.ts`](scripts/deploy/deploy-membership.ts), and [`scripts/verify/verify-contracts.ts`](scripts/verify/verify-contracts.ts).

## Validation checklist

- [ ] `npm run compile` succeeds with the pinned Solidity compiler.
- [ ] `npm test` passes badge expiry, soulbound transfer, Steward inactivity/removal and quorum tests.
- [ ] `npm run lint` passes.
- [ ] Chiado dry run passes and rejects mainnet/unknown networks.
- [ ] Independent contract review identifies no unresolved critical/high finding.
- [ ] Deployment receipt is recorded with no real funds or private secrets.

## Related documentation

- [Product Requirements Document](docs/PRD.md)
- [Constitution](ILLUKIDAO.md)
- [Operating model](docs/OPERATING_MODEL.md)
- [Treasury](docs/TREASURY.md)
- [Voting](docs/VOTING.md)
- [Execution](docs/EXECUTION.md)
- [NFT classes](docs/NFTS.md)
- [Node operations](docs/NODE_OPERATIONS.md)
- [Tokenomics](docs/TOKENOMICS.md)
- [Open decisions](docs/OPEN_DECISIONS.md)
- [Launch checklist](docs/LAUNCH_CHECKLIST.md)
- [Context and build summary](docs/CONTEXT_BRIEF.md)
- [Build summary](docs/BUILD_SUMMARY.md)
- [Decisions](docs/DECISIONS.md)
