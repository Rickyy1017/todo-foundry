// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script, console} from "forge-std/Script.sol";
import {Todo} from "../src/Todo.sol";

contract DeployTodoScript is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");

        vm.startBroadcast(deployerPrivateKey);

        Todo todo = new Todo();
        console.log("Todo contract deployed at:", address(todo));

        vm.stopBroadcast();
    }
}

