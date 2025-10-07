// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {SideEntranceLenderPool} from "../../src/SideEntranceLenderPool.sol";

contract Handler is Test {
    SideEntranceLenderPool pool;

    bool canWithdraw;

    constructor(SideEntranceLenderPool _pool) {
        pool = _pool;
        vm.deal(address(this), 10 ether);
    }

    function execute() external payable {
        pool.deposit{value: msg.value}();
        canWithdraw = true;
    }

    function withdraw() external {
        if (canWithdraw) pool.withdraw();
    }

    function flashloan(uint amount) external {
        pool.flashloan(amount);
    }

    receive() external payable {}
}
