// SPDX-License-Identifier: MIT
pragma solidity ^0.8.29;

/// @notice The subset of the official Agent ID registry that idpin uses.
interface IAgentId {
    function balanceOf(address owner) external view returns (uint256);
    function handleOf(address owner) external view returns (string memory);
}
