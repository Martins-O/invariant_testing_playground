// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity ^0.8.13;

contract Deposit {
    address public seller = msg.sender;
    mapping(address => uint256) public balance;

    function deposit() public payable {
        balance[msg.sender] += msg.value;
    }

    function withdraw() external {
        uint256 amount = balance[msg.sender];
        balance[msg.sender] = 0;
        (bool s, ) = msg.sender.call{value: amount}("");
        require(s, "Transfer failed");
    }

    // function changeBalance(address depositor, uint256 amount) external {
    //     balance[depositor] = amount;
    // }
}
