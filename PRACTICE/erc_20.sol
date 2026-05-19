// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract MyToken {
string public constant name="APP";
string public constant symbol="AS";
uint8 public  constant decimals =18;
uint256 public totalSupply;
address public owner;
bool paused=false;

mapping(address => uint256) public balances;
mapping(address => mapping(address=>uint256)) public allowances;
mapping(address => bool) public whitelist;

event Transfer(address from,address to,uint value);
event Approval(address owner,address spender,uint value);

modifier onlyOwner (){
    require(msg.sender==owner,"NOT OWNER");
    _;
}

modifier isWhiteListed() {
    require(whitelist[msg.sender]==true,"NOT WHITELISTED");
    _;

}

modifier isPaused(){
    require (!paused,"ACC PASUED");
    _;
}


constructor(uint256 _totalSupply){
totalSupply=_totalSupply*10**decimals;
owner=msg.sender;
balances[msg.sender]=totalSupply;
whitelist[msg.sender]=true;
emit Transfer(address(0),msg.sender,totalSupply);
}

function pause() public onlyOwner {
    paused = true;
}

function unpause() public onlyOwner {
    paused = false;
}

function whiteList(address acc) isPaused onlyOwner public {
       whitelist[acc]=true;
}
function removeWhitelist(address acc ) public isPaused isWhiteListed onlyOwner{
    whitelist[acc]=false;
}

function balanceOf(address from) public view returns (uint256){
    return balances[from];
}

function allowance(address _owner,address _spender) public view returns(uint256){
    return allowances[_owner][_spender];
}

function transfer(address to,uint256 value) isPaused isWhiteListed public returns(bool){
  uint256  _value=value*10**decimals;
require(balances[msg.sender]>=_value , "Insufficient Balance");
balances[msg.sender] -= _value;
balances[to] +=_value;
emit Transfer(msg.sender, to, value);
return true;
}

function approve(address spender,uint256 amount) isPaused isWhiteListed public  returns(bool){
allowances[msg.sender][spender]=amount*10**decimals;
emit Approval(msg.sender, spender, amount);
return true;
}

function transferFrom(address from,address to , uint256 value) isPaused isWhiteListed public returns (bool){
    uint256 _value=value*10**decimals;
    require(balances[from]>=_value,"Insufficient Balances");
    require(allowances[from][msg.sender] >=_value ,"Insufficient Allowance");
    balances[from] -=_value;
    balances[to] +=_value;
    allowances[from][msg.sender]-=_value;
    emit Transfer(from, to, value);
    return true;
}

function mint(address to,uint amt) isPaused isWhiteListed public onlyOwner returns  (bool)
{
uint256 mintamt = amt*10**decimals;
totalSupply += mintamt;
 balances[to] += mintamt;
emit Transfer(address(0), to, amt);
return true;
}
function burn(uint amt)  isPaused isWhiteListed public {
    uint256  _amt=amt*10**decimals;
    require(balances[msg.sender] >=_amt,"Insufficient Token");
    balances[msg.sender]-=_amt;
    totalSupply -=_amt;
    emit Transfer(msg.sender,address(0), amt);
}


function increaseAllowance(address spender,uint value) isPaused isWhiteListed public returns (bool) {
    uint256 _value=value*10**decimals;
    allowances[msg.sender][spender] +=_value;  
    return true;
} 

function decreaseAllowance(address spender,uint value) isPaused isWhiteListed public returns(bool){
    uint256 _value=value*10**decimals;
    require (allowances[msg.sender][spender] >=_value , "INVALID" );
    allowances[msg.sender][spender] -=_value;
    return true;
}

}
