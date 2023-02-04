// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;
contract Tip {
    event TipSent(address indexed from, address indexed to, uint256 amount, string ipfsHash);
    function sendTip(address payable to, string calldata ipfsHash) external payable {
        require(msg.value > 0, "NO_VALUE"); to.transfer(msg.value); emit TipSent(msg.sender, to, msg.value, ipfsHash);
    }
}
