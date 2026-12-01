// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import {AccessControl} from "@openzeppelin/contracts/access/AccessControl.sol";
import {SoulboundCredential} from "./SoulboundCredential.sol";

/// @notice Free, non-transferable Participant credential with annual and inactivity expiry.
contract ParticipantBadge is SoulboundCredential, AccessControl {
    bytes32 public constant ISSUER_ROLE = keccak256("ISSUER_ROLE");
    uint64 public constant YEAR = 365 days;
    uint64 public constant INACTIVITY_LIMIT = 180 days;

    struct Badge { uint64 expiresAt; uint64 lastActivityAt; bool revoked; }
    mapping(uint256 => Badge) public badges;
    mapping(address => uint256) public tokenOf;
    uint256 public nextTokenId = 1;

    error AlreadyHasBadge();
    error InvalidToken();
    error BadgeInactive();

    event BadgeIssued(address indexed account, uint256 indexed tokenId, uint64 expiresAt);
    event BadgeRenewed(uint256 indexed tokenId, uint64 expiresAt);
    event ActivityRecorded(uint256 indexed tokenId, uint64 timestamp);
    event BadgeRevoked(uint256 indexed tokenId);

    constructor(address admin) SoulboundCredential("ILLUKI Participant Badge", "IPART") {
        _grantRole(DEFAULT_ADMIN_ROLE, admin);
        _grantRole(ISSUER_ROLE, admin);
    }

    function issue(address account) external onlyRole(ISSUER_ROLE) returns (uint256 id) {
        if (tokenOf[account] != 0) revert AlreadyHasBadge();
        id = nextTokenId++;
        uint64 now64 = uint64(block.timestamp);
        badges[id] = Badge(now64 + YEAR, now64, false);
        tokenOf[account] = id;
        _safeMint(account, id);
        emit BadgeIssued(account, id, now64 + YEAR);
    }

    function renew(uint256 id) external onlyRole(ISSUER_ROLE) {
        Badge storage badge = badges[id];
        if (_ownerOf(id) == address(0) || badge.revoked) revert InvalidToken();
        uint64 expiry = uint64(block.timestamp) + YEAR;
        badge.expiresAt = expiry;
        badge.lastActivityAt = uint64(block.timestamp);
        emit BadgeRenewed(id, expiry);
    }

    /// @dev Self-reported activity avoids surveillance; it is not proof of meaningful participation.
    function recordActivity() external {
        uint256 id = tokenOf[msg.sender];
        if (id == 0 || !isActive(id)) revert BadgeInactive();
        badges[id].lastActivityAt = uint64(block.timestamp);
        emit ActivityRecorded(id, uint64(block.timestamp));
    }

    function revoke(uint256 id) external onlyRole(ISSUER_ROLE) {
        Badge storage badge = badges[id];
        if (_ownerOf(id) == address(0) || badge.revoked) revert InvalidToken();
        badge.revoked = true;
        tokenOf[ownerOf(id)] = 0;
        _burn(id);
        emit BadgeRevoked(id);
    }

    function isActive(uint256 id) public view returns (bool) {
        Badge memory badge = badges[id];
        return _ownerOf(id) != address(0) && !badge.revoked && block.timestamp < badge.expiresAt
            && block.timestamp < uint256(badge.lastActivityAt) + INACTIVITY_LIMIT;
    }

    function supportsInterface(bytes4 interfaceId) public view override(ERC721, AccessControl) returns (bool) {
        return super.supportsInterface(interfaceId);
    }
}
