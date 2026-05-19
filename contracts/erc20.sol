// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {ERC20Burnable} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";

contract ercTest is ERC20,Ownable,ERC20Burnable {
    mapping(address => bool) public whitelist;
    constructor()ERC20("APP Token", "APT")
        Ownable(msg.sender) {
            _mint(msg.sender, 100 ether);
            whitelist[msg.sender]=true;     }
    function  addWhitelist (address user) public onlyOwner{
        whitelist[user]=true;     }
    function removeWhitelist(address user) public onlyOwner{
        whitelist[user]=false;      }
    function mint(address to,uint256 amount) public onlyOwner{
        _mint(to, amount);      }
    function _update(address from ,address to,uint256 value) internal override(ERC20)
    {
         if (from != address(0)) {
            require( whitelist[from],"Sender not whitelisted");        }
                    super._update(from, to, value);         }   }

