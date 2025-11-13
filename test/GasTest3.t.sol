// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/GasCompare3.sol";

contract GasTest3 is Test {
    Slot2Contract slot2Contract;
    Slot3Contract slot3Contract;

    function setUp() public {
        slot2Contract = new Slot2Contract();
        slot3Contract = new Slot3Contract();
    }

    function testGetSumResult() public view {
        uint256 result1 = slot2Contract.getSumResult();
        uint256 result2 = slot3Contract.getSumResult();
        assertEq(result1, result2);
    }
}
