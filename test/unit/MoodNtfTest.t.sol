// SPDX-License-Identifier

pragma solidity ^0.8.24;

import {Test, console} from "forge-std/Test.sol";
import {MoodNft} from "src/MoodNft.sol";
import {Base64} from "@openzepplin/contracts/utils/Base64.sol";

contract MoodNftTest is Test {
    MoodNft public moodNft;

    string public SAD_SVG_URI;
    string public HAPPY_SVG_URI;

    address USER = makeAddr("user");

    function setUp() external {
        SAD_SVG_URI = Base64.encode(bytes(vm.readFile("./img/sad.svg")));
        HAPPY_SVG_URI = Base64.encode(bytes(vm.readFile("./img/happy.svg")));
        moodNft = new MoodNft(SAD_SVG_URI, HAPPY_SVG_URI);
    }

    function testViewTokenUri() public {
        vm.prank(USER);
        moodNft._mint();
        console.log(moodNft.tokenURI(0));
    }
}
