# Node operations

**Status:** design requirements; no node software or staking contract exists.

## Scope

Personal AI Custody and Inference Nodes provide private inference, encrypted memory custody, governance attestation and verified chart computation for EVE/NOAH. Node operators stake an approved security bond and serve against published standards.

## Required safeguards

- Private inference in a reviewed TEE/MPC architecture; state threat model and leakage assumptions.
- Encrypted memory custody with client-controlled keys, narrow operator access, retention/deletion and breach process.
- Governance attestation using ZKPs or equivalent privacy-preserving proof where feasible; publish proof scope and not personal memory.
- Chart verification: reproducible inputs, methodology/version, independent test vector and visible uncertainty.
- Stake-to-serve: approved bond asset/amount and slashing policy; no token contract or reward formula implemented here.
- Slashing grounds: privacy breach, incorrect inference, censorship or collusion, as defined by separate evidence and due-process rules.
- Node changes require notice, simulation, continuity and appeal; automated slashing cannot be the sole adjudicator.

## Admission and removal

Layer 5 publishes node standards and slashing policy. Admission/rejection, conflict disclosures, appeal, incident response and bond release require independently auditable records. A Security Guardian pause is narrow and temporary; it cannot spend, rewrite evidence or replace an adjudication process.

## Launch blockers

Independent privacy/security, cryptography, TEE/MPC, ZK and legal review; audited software; reproducible inference and chart verification; tested key/recovery and incident process; and OD-01/05/08 decisions. No node service, staking, bond or slash is deployed by this repository.
