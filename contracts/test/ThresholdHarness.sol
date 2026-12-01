// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;
import {VotingThresholds} from "../contracts/modules/VotingThresholds.sol";
contract ThresholdHarness {
    function quorum(uint16 participation, bool highStakes) external pure returns (bool) {
        return VotingThresholds.quorumMet(participation, highStakes);
    }
    function passes(uint16 yesVotes, uint16 noVotes, uint16 abstentions, bool highStakes) external pure returns (bool) {
        return VotingThresholds.passes(yesVotes, noVotes, abstentions, highStakes);
    }
}
