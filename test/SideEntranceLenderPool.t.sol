// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.13;

import {Test} from "forge-std/Test.sol";
import {Vm} from "forge-std/Vm.sol";
import {console2} from "forge-std/console2.sol";

import {SideEntranceLenderPool} from "../../src/SideEntranceLenderPool.sol";
import {Handler} from "./Handler/handler.t.sol";

contract SideEntranceLenderPoolTest is Test {
    SideEntranceLenderPool pool;
    Handler handler;

    function setUp() external {
        pool = new SideEntranceLenderPool{value: 25 ether}();
        handler = new Handler(pool);
        targetContract(address(handler));
    }

    function invariant_poolBalanceAlwaysGtThanInitialBalance() external {
        assert(address(pool).balance >= pool.initialPoolBalance());
    }
}
