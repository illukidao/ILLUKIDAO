// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import {AccessControl} from "@openzeppelin/contracts/access/AccessControl.sol";
import {SoulboundCredential} from "./SoulboundCredential.sol";

/// @notice Contribution-history credential; no monetary vesting or compensation is represented.
contract ContributorVestingNFT is SoulboundCredential, AccessControl {
    bytes32 public constant ISSUER_ROLE = keccak256("ISSUER_ROLE");
    struct Contribution { uint64 expiresAt; bool revoked; bytes32 evidenceHash; }
    mapping(uint256 => Contribution) public contributions;
    uint256 public nextTokenId = 1;

    error InvalidToken();
    event ContributionCredentialIssued(address indexed account, uint256 indexed tokenId, uint64 expiresAt);
    event ContributionCredentialRevoked(uint256 indexed tokenId);

    constructor(address admin) SoulboundCredential("ILLUKI Contributor Vesting Record", "ICONTRIB") {
        _grantRole(DEFAULT_ADMIN_ROLE, admin);
        _grantRole(ISSUER_ROLE, admin);
    }

    function issue(address account, uint64 duration, bytes32 evidenceHash) external onlyRole(ISSUER_ROLE) returns (uint256 id) {
        require(account != address(0) && duration > 0, "invalid credential");
        id = nextTokenId++;
        uint64 expiry = uint64(block.timestamp) + duration;
        contributions[id] = Contribution(expiry, false, evidenceHash);
        _safeMint(account, id);
        emit ContributionCredentialIssued(account, id, expiry);
    }

    function revoke(uint256 id) external onlyRole(ISSUER_ROLE) {
        if (_ownerOf(id) == address(0) || contributions[id].revoked) revert InvalidToken();
        contributions[id].revoked = true;
        _burn(id);
        emit ContributionCredentialRevoked(id);
    }

    function isActive(uint256 id) external view returns (bool) {
        Contribution memory c = contributions[id];
        return _ownerOf(id) != address(0) && !c.revoked && block.timestamp < c.expiresAt;
    }

    function supportsInterface(bytes4 interfaceId) public view override(ERC721, AccessControl) returns (bool) {
        return super.supportsInterface(interfaceId);
    }
}
