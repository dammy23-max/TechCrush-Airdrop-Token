// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {ERC20} from "openzeppelin-contracts/contracts/token/ERC20/ERC20.sol";
import {Ownable} from "openzeppelin-contracts/contracts/access/Ownable.sol";

contract Airdrop is Ownable {
    ERC20 public immutable TOKEN;

    constructor(address _tokenAddress) Ownable(msg.sender) {
    TOKEN = ERC20(_tokenAddress);
    }

    function airdrop(address[] calldata _addresses, uint256[] calldata _amounts) external onlyOwner {
        require(_addresses.length == _amounts.length, "Airdrop: Arrays must have the same length");
        uint256 totalAmount = 0;
        for (uint256 i = 0; i < _amounts.length; i++) {
            totalAmount += _amounts[i];
        }
        require(TOKEN.balanceOf(address(this)) >= totalAmount, "Airdrop: Insufficient token balance");

        for (uint256 i = 0; i < _addresses.length; i++) {
            require(TOKEN.transfer(_addresses[i], _amounts[i]), "Airdrop: Transfer failed");
        }
    }

    function withdraw() external onlyOwner {
        uint256 remainingBalance = TOKEN.balanceOf(address(this));
        if (remainingBalance > 0) {
            require(TOKEN.transfer(owner(), remainingBalance), "Airdrop: Withdraw failed");
        }
    }
}
