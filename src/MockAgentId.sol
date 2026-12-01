// SPDX-License-Identifier: MIT
pragma solidity ^0.8.29;

import { IAgentId } from "./IAgentId.sol";

/// @title MockAgentId
/// @notice Testnet-only stand-in for the official Agent ID registry, which
///         is not deployed on BSC testnet. One non-transferable token per
///         wallet. Never use this address on BNB Chain mainnet.
contract MockAgentId is IAgentId {
    string public constant name = "Mock Agent ID";
    string public constant symbol = "MOCKAI";

    mapping(address => uint256) public override balanceOf;
    mapping(address => string) private _handleOf;
    mapping(uint256 => address) public ownerOf;
    uint256 public totalSupply;

    event Transfer(address indexed from, address indexed to, uint256 indexed tokenId);

    error AlreadyMinted();
    error HandleEmpty();
    error NonTransferable();

    /// @notice Mint a single mock ID to the caller, with a handle for display.
    function mint(string calldata handle_) external {
        if (balanceOf[msg.sender] != 0) revert AlreadyMinted();
        if (bytes(handle_).length == 0) revert HandleEmpty();
        totalSupply += 1;
        uint256 id = totalSupply;
        balanceOf[msg.sender] = 1;
        _handleOf[msg.sender] = handle_;
        ownerOf[id] = msg.sender;
        emit Transfer(address(0), msg.sender, id);
    }

    function handleOf(address owner) external view override returns (string memory) {
        return _handleOf[owner];
    }

    function transferFrom(address, address, uint256) external pure {
        revert NonTransferable();
    }

    function safeTransferFrom(address, address, uint256) external pure {
        revert NonTransferable();
    }

    function safeTransferFrom(address, address, uint256, bytes calldata) external pure {
        revert NonTransferable();
    }
}
