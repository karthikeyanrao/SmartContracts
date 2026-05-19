
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract sample{
    enum OrderStatus{Created,Paid,Failed,Canceled}
    struct Order{uint id;address buyer;uint amt;OrderStatus status;}
    mapping(uint=>Order) public orders;
    uint public nxtOrderID;

    function createOrder() payable public returns(uint){
        uint id=nxtOrderID++;
        orders[id]=Order({id:id,buyer:msg.sender,amt:msg.value,status:OrderStatus.Created});
        return id;
    }

    function payOrder(uint id) public{
        require(orders[id].status==OrderStatus.Created,"ORDER NOT CREATED");
        orders[id].status=OrderStatus.Paid;

    }

    function CancelOrder(uint id) public{
        require(orders[id].status==OrderStatus.Created,"ORDER NOT CREATED");
        orders[id].status=OrderStatus.Canceled;
    }
    function getStatus(uint id) public view returns(OrderStatus){
    return orders[id].status;
}
}