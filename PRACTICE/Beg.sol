// SPDX-License-Identifier: MIT


// contract Hello{
//     uint256 public count=0 ;
//     function getCount() public view returns(uint256) {
//         return count;
//     }
//     function  Inc() public {
//         count +=1;}
//     function Dec() public {
//         count -=1;
//     }
// }

// pragma solidity ^0.8.26;

// contract modif {
// bool paused=false;
//    uint count=0;
//    modifier WhenPaused(){
//     require (!paused,"Paused");
//     _;
//    }
//     function get() view public returns(uint){
//         return count;
//     }
//     function pause() public returns (bool){
//         return paused= (!paused);
//     }
//     function inc() WhenPaused public {
//         count++;
//     }
//     function dec() WhenPaused public{
//         count-=1;
//     }

// }


pragma solidity ^0.8.26;

contract struc{
    struct myStruct{
    string name;
    uint rollno;
    uint mobile;
}
    myStruct[] strr;
function create(string calldata _name,uint _roll,uint _mob) public{
    strr.push(myStruct(_name,_roll,_mob));
}

}


