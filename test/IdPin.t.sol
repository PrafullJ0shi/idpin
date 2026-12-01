// SPDX-License-Identifier: MIT
pragma solidity ^0.8.29;

import { Test } from "forge-std/Test.sol";
import { IdPin } from "../src/IdPin.sol";
import { MockAgentId } from "../src/MockAgentId.sol";

contract IdPinTest is Test {
    MockAgentId internal ids;
    IdPin internal board;
    address internal alice = address(0xA11CE);
    address internal bob = address(0xB0B);

    function setUp() public {
        ids = new MockAgentId();
        board = new IdPin(ids);
        vm.prank(alice);
        ids.mint("alice");
    }

    function test_holder_can_set_and_read_a_pin() public {
        vm.prank(alice);
        board.setPin("on duty until 18:00 UTC");
        (string memory text, uint64 at, bool set) = board.getPin(alice);
        assertTrue(set);
        assertEq(text, "on duty until 18:00 UTC");
        assertEq(at, uint64(block.timestamp));
        assertEq(board.posterCount(), 1);
        assertEq(board.posterAt(0), alice);
        assertEq(ids.handleOf(alice), "alice");
    }

    function test_non_holder_cannot_set_or_clear() public {
        vm.prank(bob);
        vm.expectRevert(IdPin.NotAgentIdHolder.selector);
        board.setPin("hello");
        vm.prank(bob);
        vm.expectRevert(IdPin.NotAgentIdHolder.selector);
        board.clearPin();
    }

    function test_empty_and_too_long_pins_revert() public {
        vm.prank(alice);
        vm.expectRevert(IdPin.PinEmpty.selector);
        board.setPin("");
        bytes memory long = new bytes(257);
        for (uint256 i = 0; i < 257; i++) long[i] = "a";
        vm.prank(alice);
        vm.expectRevert(IdPin.PinTooLong.selector);
        board.setPin(string(long));
    }

    function test_update_keeps_a_single_poster_slot() public {
        vm.prank(alice);
        board.setPin("one");
        vm.prank(alice);
        board.setPin("two");
        (string memory text,, bool set) = board.getPin(alice);
        assertTrue(set);
        assertEq(text, "two");
        assertEq(board.posterCount(), 1);
    }

    function test_clear_removes_text_and_rejects_a_second_clear() public {
        vm.prank(alice);
        board.setPin("one");
        vm.prank(alice);
        board.clearPin();
        (string memory text,, bool set) = board.getPin(alice);
        assertFalse(set);
        assertEq(text, "");
        vm.prank(alice);
        vm.expectRevert(IdPin.PinNotSet.selector);
        board.clearPin();
    }

    function test_mock_id_is_one_per_wallet_and_non_transferable() public {
        vm.prank(alice);
        vm.expectRevert(MockAgentId.AlreadyMinted.selector);
        ids.mint("alice-again");
        vm.prank(alice);
        vm.expectRevert(MockAgentId.NonTransferable.selector);
        ids.transferFrom(alice, bob, 1);
        assertTrue(board.hasAgentId(alice));
        assertFalse(board.hasAgentId(bob));
    }

    function test_256_byte_pin_is_accepted() public {
        bytes memory ok = new bytes(256);
        for (uint256 i = 0; i < 256; i++) ok[i] = "b";
        vm.prank(alice);
        board.setPin(string(ok));
        (string memory text,, bool set) = board.getPin(alice);
        assertTrue(set);
        assertEq(bytes(text).length, 256);
    }
}
