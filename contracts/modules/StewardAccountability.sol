// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import {AccessControl} from "@openzeppelin/contracts/access/AccessControl.sol";
import {StewardNFT} from "../membership/StewardNFT.sol";

/// @notice Auditable recorder for externally verified Steward obligations and due-process removal.
/// @dev Reporters attest to off-chain Snapshot/rationale/report evidence; this contract does not judge truth.
contract StewardAccountability is AccessControl {
    bytes32 public constant REPORTER_ROLE = keccak256("REPORTER_ROLE");
    bytes32 public constant GUARDIAN_ROLE = keccak256("GUARDIAN_ROLE");
    uint16 public constant SEATS = 144;
    uint16 public constant ORDINARY_QUORUM = 96;
    uint16 public constant HIGH_STAKES_QUORUM = 120;
    uint64 public constant APPEAL_WINDOW = 7 days;
    uint64 public constant FAILURE_WINDOW = 180 days;

    enum RemovalReason { None, BelowSixtyPercent, RepeatedProbation, ParticipationFailures, MissedReports }
    struct Status {
        uint8 consecutiveProbation;
        uint8 consecutiveMissedReports;
        uint8 consecutiveMissedAssemblies;
        uint8 failuresInWindow;
        uint64 failureWindowStartedAt;
        uint64 removalAppealDeadline;
        RemovalReason removalReason;
        bool removalPending;
    }
    struct Period { uint16 eligibleVotes; uint16 qualifyingVotes; uint64 closedAt; }
    StewardNFT public immutable stewardNFT;
    mapping(uint16 => uint256) public tokenForSeat;
    mapping(uint16 => Status) public status;
    mapping(uint16 => mapping(uint64 => Period)) public periods;

    error InvalidSeat();
    error InvalidEvidence();
    error NoPendingRemoval();
    error AppealExpired();
    error AppealStillOpen();

    event PeriodReported(uint16 indexed seat, uint64 indexed periodId, uint16 eligible, uint16 qualified, uint256 participationBps);
    event ProbationChanged(uint16 indexed seat, uint8 consecutivePeriods, bool active);
    event RemovalTriggered(uint16 indexed seat, RemovalReason reason, uint64 appealDeadline);
    event AppealResolved(uint16 indexed seat, bool upheld);
    event RemovalFinalized(uint16 indexed seat, uint256 tokenId);
    event AssemblyAttendance(uint16 indexed seat, bool attended, uint8 consecutiveMisses);
    event QuorumEvaluated(uint16 participation, uint16 required, bool met, bool highStakes);

    constructor(address admin, StewardNFT stewardNFT_) {
        require(address(stewardNFT_) != address(0), "invalid NFT");
        stewardNFT = stewardNFT_;
        _grantRole(DEFAULT_ADMIN_ROLE, admin);
        _grantRole(REPORTER_ROLE, admin);
        _grantRole(GUARDIAN_ROLE, admin);
    }

    function reportPeriod(uint16 seat, uint64 periodId, uint16 eligible, uint16 qualified) external onlyRole(REPORTER_ROLE) {
        _checkSeat(seat);
        if (eligible == 0 || qualified > eligible || periods[seat][periodId].closedAt != 0) revert InvalidEvidence();
        periods[seat][periodId] = Period(eligible, qualified, uint64(block.timestamp));
        uint256 bps = uint256(qualified) * 10_000 / eligible;
        Status storage s = status[seat];
        if (bps < 8_000) {
            s.consecutiveProbation += 1;
            emit ProbationChanged(seat, s.consecutiveProbation, true);
        } else {
            s.consecutiveProbation = 0;
            emit ProbationChanged(seat, 0, false);
        }
        emit PeriodReported(seat, periodId, eligible, qualified, bps);
        if (bps < 6_000) _triggerRemoval(seat, RemovalReason.BelowSixtyPercent);
        else if (s.consecutiveProbation >= 2) _triggerRemoval(seat, RemovalReason.RepeatedProbation);
    }

    function recordParticipationFailure(uint16 seat) external onlyRole(REPORTER_ROLE) {
        _checkSeat(seat);
        Status storage s = status[seat];
        if (s.failureWindowStartedAt == 0 || block.timestamp >= uint256(s.failureWindowStartedAt) + FAILURE_WINDOW) {
            s.failureWindowStartedAt = uint64(block.timestamp);
            s.failuresInWindow = 0;
        }
        s.failuresInWindow += 1;
        if (s.failuresInWindow > 2) _triggerRemoval(seat, RemovalReason.ParticipationFailures);
    }

    function recordMonthlyReport(uint16 seat, bool submitted) external onlyRole(REPORTER_ROLE) {
        _checkSeat(seat);
        Status storage s = status[seat];
        if (submitted) {
            s.consecutiveMissedReports = 0;
            return;
        }
        s.consecutiveMissedReports += 1;
        if (s.consecutiveMissedReports >= 2) {
            s.consecutiveProbation += 1;
            emit ProbationChanged(seat, s.consecutiveProbation, true);
            if (s.consecutiveProbation >= 2) _triggerRemoval(seat, RemovalReason.MissedReports);
        }
    }

    function recordAssemblyAttendance(uint16 seat, bool attended) external onlyRole(REPORTER_ROLE) {
        _checkSeat(seat);
        Status storage s = status[seat];
        if (attended) s.consecutiveMissedAssemblies = 0;
        else s.consecutiveMissedAssemblies += 1;
        emit AssemblyAttendance(seat, attended, s.consecutiveMissedAssemblies);
    }

    function evaluateQuorum(uint16 participation, bool highStakes) external returns (bool met) {
        uint16 required = highStakes ? HIGH_STAKES_QUORUM : ORDINARY_QUORUM;
        met = participation >= required;
        emit QuorumEvaluated(participation, required, met, highStakes);
    }

    function appealRemoval(uint16 seat) external {
        _checkSeat(seat);
        if (!status[seat].removalPending) revert NoPendingRemoval();
        uint256 tokenId = tokenForSeat[seat];
        require(stewardNFT.ownerOf(tokenId) == msg.sender, "seat holder only");
        if (block.timestamp > status[seat].removalAppealDeadline) revert AppealExpired();
        // Marks appeal as filed; only Layer 6 can resolve it.
        status[seat].removalAppealDeadline = type(uint64).max;
    }

    function resolveAppeal(uint16 seat, bool upholdRemoval) external onlyRole(GUARDIAN_ROLE) {
        Status storage s = status[seat];
        if (!s.removalPending || s.removalAppealDeadline != type(uint64).max) revert NoPendingRemoval();
        s.removalPending = false;
        if (!upholdRemoval) {
            s.removalReason = RemovalReason.None;
            s.consecutiveProbation = 0;
        }
        emit AppealResolved(seat, upholdRemoval);
    }

    function finalizeRemoval(uint16 seat) external {
        Status storage s = status[seat];
        if (!s.removalPending) revert NoPendingRemoval();
        if (s.removalAppealDeadline == type(uint64).max) revert AppealStillOpen();
        if (block.timestamp <= s.removalAppealDeadline) revert AppealStillOpen();
        uint256 tokenId = tokenForSeat[seat];
        s.removalPending = false;
        delete tokenForSeat[seat];
        stewardNFT.burn(tokenId);
        emit RemovalFinalized(seat, tokenId);
    }

    function _triggerRemoval(uint16 seat, RemovalReason reason) internal {
        Status storage s = status[seat];
        if (s.removalPending) return;
        s.removalPending = true;
        s.removalReason = reason;
        s.removalAppealDeadline = uint64(block.timestamp) + APPEAL_WINDOW;
        emit RemovalTriggered(seat, reason, s.removalAppealDeadline);
    }

    function _checkSeat(uint16 seat) internal view {
        if (seat < 1 || seat > SEATS || tokenForSeat[seat] == 0) revert InvalidSeat();
    }
}
