// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test} from "forge-std/Test.sol"; //Test.sol gives you all the cheatcodes and assertion functions (assertEq, vm.prank, etc.).
import {FundMe} from "../../src/FundMe.sol"; //You’re importing your FundMe contract to test its behavior.
import {DeployFundMe} from "../../script/DeployFundMe.s.sol";
import "forge-std/console.sol";
import {FundFundMe, WithdrawFundMe} from "../../script/Interactions.s.sol";

//inheritance
contract InteractionsTest is Test {
    FundMe fundMe;
    address USER = makeAddr("user"); //makeAddr is a cheatcode that creates an address from a string.
    uint256 constant SEND_VALUE = 0.1 ether; //constant saves gas -- 10e17
    uint256 constant STARTING_BALANCE = 10 ether;
    uint256 constant GAS_PRICE = 1;

    function setUp() external {
        DeployFundMe deploy = new DeployFundMe();
        fundMe = deploy.run();
        vm.deal(USER, SEND_VALUE);
    }

    function testUserCanFundInteractions() public {
        FundFundMe fundFundMe = new FundFundMe();

        fundFundMe.fundFundMe(address(fundMe));

        WithdrawFundMe withdrawFundMe = new WithdrawFundMe();
        withdrawFundMe.withdrawFundMe(address(fundMe));

        assert(address(fundMe).balance == 0);
    }
}
