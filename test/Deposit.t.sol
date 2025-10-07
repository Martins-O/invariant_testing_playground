// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.13;

import {Deposit} from "../src/Deposit.sol";
import {Test} from "forge-std/Test.sol";

contract DepositInvariantTest is Test {
    Deposit private deposit;

    function setUp() public {
        deposit = new Deposit();
        vm.deal(address(deposit), 100 ether);
    }

    function invariant_always_withdrawable() external payable {
        vm.startPrank(address(0xaa));
        vm.deal(address(0xaa), 10 ether);

        deposit.deposit{value: 1 ether}();
        uint256 balanceBefore = deposit.balance(address(0xaa));
        vm.stopPrank();
        assertEq(balanceBefore, 1 ether);

        vm.prank(address(0xaa));
        deposit.withdraw();
        uint256 balanceAfter = deposit.balance(address(0xaa));
        vm.stopPrank();
        assertGt(balanceBefore, balanceAfter);
    }

    receive() external payable {}
}
