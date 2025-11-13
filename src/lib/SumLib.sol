// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// 数组求和库
library SumLib {
    // 外部函数（库函数默认外部，支持跨合约调用）
    function arraySum(uint256[] calldata arr) external pure returns (uint256 total) {
        for (uint256 i = 0; i < arr.length; i++) {
            total += arr[i];
        }
    }
}