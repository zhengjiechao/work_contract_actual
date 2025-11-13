// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/GasCompare2.sol";

contract GasTest2 is Test {
    InternalComplexContract internalComplexContract;
    LibComplexContract libComplexContract;
    uint256[] testArr = [5,2,3,5,1,4,2]; // 测试用数组

    function setUp() public {
        internalComplexContract = new InternalComplexContract();
        libComplexContract = new LibComplexContract();
    }

    // 测算内部函数Gas（加vm.prettyPrintGas()打印详情）
    function testInternalSumGas() public view {
        // vm.prettyPrintGas("Internal function get Gas");
        internalComplexContract.internalProcessArray(testArr);
    }

    // 测算库函数Gas
    function testLibSumGas() public view {
        // vm.prettyPrintGas("Lib function get Gas");
        libComplexContract.libProcessArray(testArr);
    }
}