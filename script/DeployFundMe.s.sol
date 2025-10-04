// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {FundMe} from "../src/FundMe.sol";
import {HelperConfig} from "./HelperConfig.s.sol";

contract DeployFundMe is Script {
    function run() external returns (FundMe) {
        //before startBroadcast -> not a real transaction
        HelperConfig helperConfig = new HelperConfig(); //new address.Before broadcast because we don't wanna spend gas to deploy this on a real chain.
        address ethUsdPriceFeed = helperConfig.activeNetworkConfig();

        //after startBroadcast -> real transaction
        vm.startBroadcast();
        FundMe fundMe = new FundMe(ethUsdPriceFeed);
        vm.stopBroadcast();
        return fundMe;
    }
}
