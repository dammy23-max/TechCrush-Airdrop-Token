// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {TechCrushToken} from "../src/TechCrushToken.sol";
import {Airdrop} from "../src/Airdrop.sol";
import {Ownable} from "openzeppelin-contracts/contracts/access/Ownable.sol";

contract AirdropTest is Test {
    TechCrushToken public TOKEN;
    Airdrop public airdrop;
    address public owner;
    address[] public airdropAddresses;
    uint256[] public airdropAmounts;

    function setUp() public {
        owner = address(this);
        TOKEN = new TechCrushToken();
        airdrop = new Airdrop(address(TOKEN));

        // Transfer ownership of Airdrop contract to a test owner
        // airdrop.transferOwnership(owner);

        for (uint i = 0; i < 5; i++) {
            // forge-lint: disable-next-line(unsafe-typecast)
            airdropAddresses.push(address(uint160(uint(i + 1))));
            airdropAmounts.push((i + 1) * 100);
        }
    }

    function test_OwnerIsDeployer() public {
        assertEq(TOKEN.balanceOf(owner), 1000000 * 10 ** 18);
        assertEq(airdrop.owner(), owner);
    }

    function test_NormalTransfer() public {
        address recipient = address(uint160(6));
        uint256 amount = 1000;
        require(TOKEN.transfer(recipient, amount), "Transfer failed");
        assertEq(TOKEN.balanceOf(recipient), amount);
    }

    function test_Airdrop() public {
        uint256 totalAirdropAmount = 0;
        for (uint i = 0; i < airdropAmounts.length; i++) {
            totalAirdropAmount += airdropAmounts[i];
        }

        require(TOKEN.transfer(address(airdrop), totalAirdropAmount), "Transfer to Airdrop failed");
        assertEq(TOKEN.balanceOf(address(airdrop)), totalAirdropAmount);

        airdrop.airdrop(airdropAddresses, airdropAmounts);

        for (uint i = 0; i < airdropAddresses.length; i++) {
            assertEq(TOKEN.balanceOf(airdropAddresses[i]), airdropAmounts[i]);
        }
    }

    function test_RevertIf_AirdropDifferentLengths() public {
        uint256[] memory shortAmounts = new uint256[](4);
        for (uint i = 0; i < 4; i++) {
            shortAmounts[i] = (i + 1) * 100;
        }

        vm.expectRevert("Airdrop: Arrays must have the same length");
        airdrop.airdrop(airdropAddresses, shortAmounts);
    }

    function test_RevertIf_AirdropNotOwner() public {
        vm.prank(address(uint160(7))); // a non-owner address
        vm.expectRevert(abi.encodeWithSelector(Ownable.OwnableUnauthorizedAccount.selector, address(uint160(7))));
        airdrop.airdrop(airdropAddresses, airdropAmounts);
    }

    function test_Withdraw() public {
        uint256 depositAmount = 1000;
        require(TOKEN.transfer(address(airdrop), depositAmount), "Deposit to Airdrop failed");
        assertEq(TOKEN.balanceOf(address(airdrop)), depositAmount);

        uint256 initialOwnerBalance = TOKEN.balanceOf(owner);
        airdrop.withdraw();
        assertEq(TOKEN.balanceOf(address(airdrop)), 0);
        assertEq(TOKEN.balanceOf(owner), initialOwnerBalance + depositAmount);
    }
}
