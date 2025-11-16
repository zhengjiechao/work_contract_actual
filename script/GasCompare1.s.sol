// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {console} from "forge-std/console.sol";
import {InternalSumContract} from "../src/GasCompare1.sol";

contract GasCompare1Script is Script{
    function run()external{
        uint256 privateKey = vm.envUint("PRIVATE_KEY_TEST");
        vm.startBroadcast(privateKey);

        InternalSumContract internalSumContract = new InternalSumContract();

        vm.stopBroadcast();

        console.log("==address==",address(internalSumContract));
    }
}