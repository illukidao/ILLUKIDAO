// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import {AccessControl} from "@openzeppelin/contracts/access/AccessControl.sol";
import {SoulboundCredential} from "./SoulboundCredential.sol";

/// @notice Non-transferable credential for a numbered Steward seat and term.
contract StewardNFT is SoulboundCredential, AccessControl {
    bytes32 public constant ISSUER_ROLE = keccak256("ISSUER_ROLE");
    bytes32 public constant BURN_ROLE = keccak256("BURN_ROLE");
    struct Seat { uint16 seatNumber; uint64 termEndsAt; bool revoked; }
    mapping(uint256 => Seat) public seats;
    mapping(uint16 => uint256) public tokenForSeat;
    uint256 public nextTokenId = 1;

    error SeatOccupied();
    error InvalidToken();
    event StewardSeated(uint16 indexed seatNumber, address indexed account, uint256 indexed tokenId, uint64 termEndsAt);
    event StewardRemoved(uint16 indexed seatNumber, uint256 indexed tokenId);

    constructor(address admin) SoulboundCredential("ILLUKI Steward Seat", "ISTEWARD") {
        _grantRole(DEFAULT_ADMIN_ROLE, admin);
        _grantRole(ISSUER_ROLE, admin);
        _grantRole(BURN_ROLE, admin);
    }

    function issue(address account, uint16 seatNumber, uint64 termEndsAt) external onlyRole(ISSUER_ROLE) returns (uint256 id) {
        require(account != address(0) && seatNumber >= 1 && seatNumber <= 144 && termEndsAt > block.timestamp, "invalid seat");
        if (tokenForSeat[seatNumber] != 0) revert SeatOccupied();
        id = nextTokenId++;
        seats[id] = Seat(seatNumber, termEndsAt, false);
        tokenForSeat[seatNumber] = id;
        _safeMint(account, id);
        emit StewardSeated(seatNumber, account, id, termEndsAt);
    }

    function burn(uint256 id) external onlyRole(BURN_ROLE) {
        Seat storage seat = seats[id];
        if (_ownerOf(id) == address(0) || seat.revoked) revert InvalidToken();
        seat.revoked = true;
        delete tokenForSeat[seat.seatNumber];
        _burn(id);
        emit StewardRemoved(seat.seatNumber, id);
    }

    function isActive(uint256 id) external view returns (bool) {
        Seat memory seat = seats[id];
        return _ownerOf(id) != address(0) && !seat.revoked && block.timestamp < seat.termEndsAt;
    }

    function supportsInterface(bytes4 interfaceId) public view override(ERC721, AccessControl) returns (bool) {
        return super.supportsInterface(interfaceId);
    }
}
