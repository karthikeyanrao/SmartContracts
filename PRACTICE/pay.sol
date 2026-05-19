//SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract Payable {

    address payable public owner;

    constructor() payable {
        owner = payable(msg.sender);
    }

    function getBalance() public view returns(uint) {
        return address(this).balance;
    }

    function transfer(address payable _to) public payable {

        (bool status,) = _to.call{value: msg.value}("");

        require(status, "NOT SENT");
    }
}