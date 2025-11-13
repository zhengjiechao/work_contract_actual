// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./lib/SumLib.sol";

// 对比1：用内部函数实现求和
contract InternalSumContract {
    // 内部函数（编译时内联，无调用开销）
    function internalArraySum(uint256[] calldata arr) public pure returns (uint256 total) {
        for (uint256 i = 0; i < arr.length; i++) {
            total += arr[i];
        }
    }
}

// 对比2：用库函数实现求和（单合约调用）
contract LibSumContract {
    // 调用库函数求和
    function libArraySum(uint256[] calldata arr) public pure returns (uint256 total) {
        total = SumLib.arraySum(arr); // 额外触发外部函数调用
    }
}