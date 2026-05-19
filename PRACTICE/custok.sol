// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract CleanToken {
    string constant name="CLEAN Token";
    string constant sym="CLEAN";
    uint8 constant decimals =18;
    address immutable owner;
    uint256 immutable totalSupply;
mapping (address => uint256) public balances;
mapping(address =>bool) public whiteListed;
mapping(address=>mapping(address=>uint)) public allowances;
bool pause=false;


event Transfer(address from,address to,uint256 value);
event Allowance(address owner,address spender,uint256 value);

    constructor (uint256 _totalSupply){
        owner=msg.sender;
        totalSupply=_totalSupply*10**decimals;
        emit Transfer(address(0),msg.sender,totalSupply);
    }

modifier isOwner(){
    require(owner==msg.sender,"Not Owner");
    _;
}
modifier isWhiteListed(){
    require(whiteListed[msg.sender]==true,"Not WhiteListed");
    _;
}

modifier isPaused(){
require(pause==false,"ACC PAUSED");
_;
}

    function mint(address to,uint256 value) public isOwner isPaused returns(bool){
        uint256 _value =value*10**decimals;
    }
    function transfer(address to,uint256 value ) isPaused public returns (bool){
       uint256  _value=value*10**decimals;
        require(balances[msg.sender]>=_value,"Balance Insufficient");
        balances[msg.sender]-=_value;
        balances[to]+=_value;
        emit Transfer(msg.sender, to, value);
        return  true;
    }

    function transferFrom(address from,address to,uint256 value) isPaused public returns (bool){
        uint256  _value=value*10**decimals;
         require(allowances[from][msg.sender]>=_value,"Low Allowance");
         require(balances[msg.sender]>=_value,"Balance Insufficient");
        balances[from]-=_value;
        balances[to]+=_value;
        allowances[from][msg.sender]-=_value;
        emit Transfer(from, to, value);
        return  true;
    }

    function allowance(address _owner,address _spender) public view returns(uint256){
    return allowances[_owner][_spender];
}

    function approve(address spender,uint256 value) isOwner isPaused public returns(bool){
        uint256  _value=value*10**decimals;
        allowances[msg.sender][spender]=_value;
        emit Allowance(msg.sender, spender, value);
    }
    function 

}   
