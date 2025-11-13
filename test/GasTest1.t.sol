// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/GasCompare1.sol";

contract GasTest1 is Test {
    InternalSumContract internalContract;
    LibSumContract libContract;
    uint256[] testArr = [1, 2, 3, 4, 5]; // 测试用数组

    function setUp() public {
        internalContract = new InternalSumContract();
        libContract = new LibSumContract();
    }

    // 测算内部函数Gas（加vm.prettyPrintGas()打印详情）
    function testInternalSumGas() public view {
        // vm.prettyPrintGas("Internal function get Gas");
        internalContract.internalArraySum(testArr);
    }

    // 测算库函数Gas
    function testLibSumGas() public view {
        // vm.prettyPrintGas("Lib function get Gas");
        libContract.libArraySum(testArr);
    }
}