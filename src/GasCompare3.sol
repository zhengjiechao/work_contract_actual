// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// 存储槽打包使用2个
contract Slot2Contract {
    uint128 param1;
    uint128 param2;
    mapping(address => uint256) param3;
    function getSumResult() public view returns (uint256) {
        return uint256(param1) + uint256(param2);
    }
}

// 存储槽打包使用3个
contract Slot3Contract {
    uint128 param1;
    mapping(address => uint256) param3;
    uint128 param2;
    function getSumResult() public view returns (uint256) {
        return uint256(param1) + uint256(param2);
    }
}
