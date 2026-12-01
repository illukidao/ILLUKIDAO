// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

/// @notice Pure governance arithmetic. The eligible denominator is always the full 144-seat chamber.
library VotingThresholds {
    uint16 internal constant SEATS = 144;
    uint16 internal constant ORDINARY_QUORUM = 96;
    uint16 internal constant HIGH_STAKES_QUORUM = 120;

    function quorumMet(uint16 participation, bool highStakes) internal pure returns (bool) {
        return participation >= (highStakes ? HIGH_STAKES_QUORUM : ORDINARY_QUORUM);
    }

    function passes(uint16 yesVotes, uint16 noVotes, uint16 abstentions, bool highStakes) internal pure returns (bool) {
        uint16 participation = yesVotes + noVotes + abstentions;
        if (!quorumMet(participation, highStakes)) return false;
        if (highStakes) return yesVotes >= HIGH_STAKES_QUORUM;
        return yesVotes > noVotes;
    }
}
