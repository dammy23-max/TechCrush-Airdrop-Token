// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {TechCrushToken} from "../src/TechCrushToken.sol";
import {Airdrop} from "../src/Airdrop.sol";

contract Deploy is Script {
    function run() external returns (TechCrushToken, Airdrop) {
        vm.startBroadcast();

        TechCrushToken TOKEN = new TechCrushToken();
        Airdrop airdrop = new Airdrop(address(TOKEN));

        vm.stopBroadcast();
        return (TOKEN, airdrop);
    }
}
