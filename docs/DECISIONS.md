# Autonomous design decisions

**Status:** implementation decisions for a reviewable, testnet-only scaffold. This log does not ratify policy or authorize deployment.

| ID | Decision | Rationale / consequence |
| --- | --- | --- |
| D-001 | Keep the seven-layer architecture and specified 144-seat chamber as the authoritative target, while labeling every authority and integration proposed until independently authorized. | Satisfies the requested blueprint without confusing code with legitimacy or operation. |
| D-002 | Use Solidity 0.8.24, Hardhat, TypeScript, OpenZeppelin Contracts 5.x, and ethers v6. | Modern compiler and maintained audited primitives; reproducible common toolchain. Pin ranges in package metadata and CI. |
| D-003 | Implement transferable=false membership credentials by overriding ERC-721 `_update`; permit mint and burn only. | OpenZeppelin 5.x centralizes transfers in `_update`; this blocks approvals/transfers while preserving issuance and revocation. |
| D-004 | Participant activity is explicit self-reported `recordActivity()` and expires after 180 days without activity, in addition to the one-year badge expiry. | Makes the user-specified inactivity rule testable without surveillance. It is not proof of meaningful participation and may create transaction cost; policy/privacy review required. |
| D-005 | Contributor credential is a revocable non-transferable vesting/history record with expiry; it does not transfer funds, promise compensation, or embody an ERC-20 vesting schedule. | The source spec calls it a Vesting NFT but no compensation/vesting asset model is authorized. Avoid implying property or tokenomics. |
| D-006 | Steward accountability is an on-chain rule recorder that requires authorized reporters for votes/reports/attendance and a guardian appeal/finalization path; automation computes objective thresholds but removal follows a challenge window. | Contract cannot verify Snapshot votes, rationale publication, reports, accommodations, or honest oracle reporting without trusted inputs. Keep evidence and process explicit; avoid pretending the chain judges truth. |
| D-007 | Encode ordinary quorum as 96/144 and constitutional/slashing quorum and affirmative requirement as 120/144; quorum and passage are separate. | Direct testable implementation of the requested thresholds; denominator remains full chamber and vacancies do not silently lower thresholds. |
| D-008 | Treat Guardian as a pause/veto and appeal role, with no treasury-spending permission; SafeSnap/Zodiac/Gardens/Snapshot are configuration guidance only. | No repository evidence verifies network support, current compatibility, or audit status. Integration and permission manifests are not deployed modules. |
| D-009 | Chiado is the only deployable network. The Gnosis mainnet config is informational and deployment scripts reject its chain ID. | User expressly prohibited mainnet and real funds. Mainnet configuration cannot accidentally authorize a deployment. |
| D-010 | Keep token and node operator policy off-chain in this scaffold; do not invent token supply, price, reward, slashing adjudication, or TEE/MPC/ZK implementation. | These require legal, privacy, cryptographic, security, and economic review. Node attestation must not expose personal AI memory. |
| D-011 | Retain `docs/PROJECT_REQUIREMENTS.md` as historic tool-neutral requirements and make `docs/PRD.md` the current authoritative product/implementation specification. | Avoid destructive removal of existing requirements and clearly explain the explicit change in tool assumptions. |
| D-012 | Do not claim tests/build ran in this API-only environment; add CI jobs and report local validation as pending until CI executes. | Honest evidence boundary; GitHub file-write tools do not provide shell access. |

## Required review before any testnet deployment

Confirm the dependency lockfile, compiler output, test report, contract source verification and deployment account are reviewed. Testnet-only deployment still requires an authorized operator and disposable test keys stored outside Git. Never put secrets in `.env.example`, commits, or CI logs.
