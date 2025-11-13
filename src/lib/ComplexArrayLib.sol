// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// 复杂数组操作库（去重+排序+求和）
library ComplexArrayLib {
    function processArray(
        uint256[] calldata arr
    ) external pure returns (uint256 total) {
        // 1. 数组去重（核心逻辑）
        uint256[] memory uniqueArr = new uint256[](arr.length);
        uint256 uniqueLen = 0;
        for (uint256 i = 0; i < arr.length; i++) {
            bool isDuplicate = false;
            for (uint256 j = 0; j < uniqueLen; j++) {
                if (arr[i] == uniqueArr[j]) {
                    isDuplicate = true;
                    break;
                }
            }
            if (!isDuplicate) {
                uniqueArr[uniqueLen] = arr[i];
                uniqueLen++;
            }
        }

        // 2. 数组排序（核心逻辑）
        for (uint256 i = 0; i < uniqueLen; i++) {
            for (uint256 j = i + 1; j < uniqueLen; j++) {
                if (uniqueArr[i] > uniqueArr[j]) {
                    (uniqueArr[i], uniqueArr[j]) = (uniqueArr[j], uniqueArr[i]);
                }
            }
        }

        // 3. 求和
        for (uint256 i = 0; i < uniqueLen; i++) {
            total += uniqueArr[i];
        }
    }
}
