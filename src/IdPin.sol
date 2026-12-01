// SPDX-License-Identifier: MIT
pragma solidity ^0.8.29;

import { IAgentId } from "./IAgentId.sol";

/// @title IdPin
/// @notice A public pin board. Only an address that holds an Agent ID may
///         set or clear its own pin. There is no owner, no fee, and no
///         transfer of user funds.
contract IdPin {
    uint256 public constant MAX_BYTES = 256;

    IAgentId public immutable agentId;

    struct Pin {
        string text;
        uint64 updatedAt;
        bool set;
    }

    mapping(address => Pin) private _pins;
    address[] private _posters;

    event PinSet(address indexed poster, string text, uint64 updatedAt);
    event PinCleared(address indexed poster, uint64 clearedAt);

    error NotAgentIdHolder();
    error PinEmpty();
    error PinTooLong();
    error PinNotSet();

    constructor(IAgentId agentId_) {
        agentId = agentId_;
    }

    function setPin(string calldata text) external {
        if (agentId.balanceOf(msg.sender) == 0) revert NotAgentIdHolder();
        uint256 n = bytes(text).length;
        if (n == 0) revert PinEmpty();
        if (n > MAX_BYTES) revert PinTooLong();
        Pin storage p = _pins[msg.sender];
        if (!p.set) _posters.push(msg.sender);
        p.text = text;
        p.updatedAt = uint64(block.timestamp);
        p.set = true;
        emit PinSet(msg.sender, text, p.updatedAt);
    }

    function clearPin() external {
        if (agentId.balanceOf(msg.sender) == 0) revert NotAgentIdHolder();
        Pin storage p = _pins[msg.sender];
        if (!p.set) revert PinNotSet();
        delete _pins[msg.sender];
        emit PinCleared(msg.sender, uint64(block.timestamp));
    }

    function getPin(address poster) external view returns (string memory text, uint64 updatedAt, bool set) {
        Pin storage p = _pins[poster];
        return (p.text, p.updatedAt, p.set);
    }

    function posterCount() external view returns (uint256) {
        return _posters.length;
    }

    function posterAt(uint256 i) external view returns (address) {
        return _posters[i];
    }

    function hasAgentId(address who) external view returns (bool) {
        return agentId.balanceOf(who) > 0;
    }
}
