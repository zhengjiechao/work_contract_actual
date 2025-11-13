// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./lib/ComplexArrayLib.sol";

// 对比1：内部函数实现复杂逻辑（代码重复，编译后字节码长）
contract InternalComplexContract {
    function internalProcessArray(
        uint256[] calldata arr
    ) public pure returns (uint256 total) {
        // 以下代码和库函数完全一致（去重+排序+求和），重复编写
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

        for (uint256 i = 0; i < uniqueLen; i++) {
            for (uint256 j = i + 1; j < uniqueLen; j++) {
                if (uniqueArr[i] > uniqueArr[j]) {
                    (uniqueArr[i], uniqueArr[j]) = (uniqueArr[j], uniqueArr[i]);
                }
            }
        }

        for (uint256 i = 0; i < uniqueLen; i++) {
            total += uniqueArr[i];
        }
    }
}

// 对比2：库函数实现复杂逻辑（调用库，自身代码短）
contract LibComplexContract {
    function libProcessArray(
        uint256[] calldata arr
    ) public pure returns (uint256 total) {
        total = ComplexArrayLib.processArray(arr); // 仅1行调用
    }
}
