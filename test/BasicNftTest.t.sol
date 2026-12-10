// SPDX-License-Identifier: MIT

pragma solidity ^0.8.24;

import {Test, console} from "forge-std/Test.sol";
import {DeployBasicNft} from "script/DeployBasicNft.s.sol";
import {BasicNft} from "src/BasicNft.sol";

contract BasicNftTest is Test {
    DeployBasicNft public deployer;
    BasicNft public basicNft;
    address public USER = makeAddr("user");
    string public constant Wolf = "ipfs://bafybeibuje5jcerbjzh7g5e4cmxnyc3bnesxemz7bcu4u4vlwpwe3bwuxi";

    function setUp() public {
        deployer = new DeployBasicNft();
        basicNft = deployer.run();
    }

    function testCheckNameIsCorrect() public view {
        string memory expectedName = "Wolf";
        string memory actualName = basicNft.name();
        assert(keccak256(abi.encodePacked(expectedName)) == keccak256(abi.encodePacked(actualName)));
    }

    function testMint() public {
        vm.prank(USER);
        basicNft.mintNFT(Wolf);

        assert(basicNft.balanceOf(USER) == 1);
        assert(keccak256(abi.encodePacked(Wolf)) == keccak256(abi.encodePacked(basicNft.tokenURI(0))));
    }
}
