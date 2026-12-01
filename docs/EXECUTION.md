# Execution and Zodiac module policy

**Status:** candidate architecture only. No module deployment, Safe transaction permission, challenge bond, cooldown or oracle is configured by this document.

## Intended path

1. Publish proposal ID, exact calldata, recipient, amount, budget authority, conflict disclosures, quorum and threshold.
2. Run the layer-specific vote and independently reproduce eligibility/tally.
3. Queue only the exact approved payload through SafeSnap using the Zodiac Reality Module, after version/network support and oracle/challenge assumptions are reviewed.
4. Apply a public challenge period and a configured challenge bond/cooldown selected by policy. These values are intentionally unset until OD-05 and OD-08 review.
5. Permit a narrow Guardian veto or emergency pause with clause, evidence, reason, expiry and appeal; no spending or payload edits.
6. Simulate, timelock and execute through the scoped Safe only after challenges close; publish transaction receipt, Blockscout link, reconciliation and post-action report.

A changed recipient, amount, calldata, or scope requires a new vote. SafeSnap/Reality oracle and challenge assumptions are security-critical; a Snapshot result itself does not move funds. Current module addresses, compiler version, chain support, audits, upgradeability, failure handling and permissions must be checked against primary vendor documentation immediately before any testnet deployment. This repo does not claim compatibility.

## Configuration gate

- Safe and module on Gnosis Chiado; verify chain ID 10200 and source.
- SafeSnap module only on an isolated test Safe; no real funds.
- Explicit challenge duration, bond asset/amount, cooldown, arbitrator assumptions and cancellation path approved and tested.
- Zodiac Roles Modifier enforces function-level allowlist; Guardian can pause only the listed execution path.
- Independent transaction simulation, challenge/reorg/timeout tests, signer recovery and incident drill.

See `TREASURY.md`, `VOTING.md`, [OD-05/OD-08](OPEN_DECISIONS.md), and `SECURITY_INCIDENT_RESPONSE_DRAFT.md`.
