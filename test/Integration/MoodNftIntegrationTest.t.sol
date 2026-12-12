// SPDX-License-Identifier: MIT

pragma solidity ^0.8.24;

import {Test, console} from "forge-std/Test.sol";
import {MoodNft} from "src/MoodNft.sol";
import {Base64} from "@openzepplin/contracts/utils/Base64.sol";
import {DeployMoodNft} from "script/DeployMoodNft.s.sol";

contract MoodNftTest is Test {
    MoodNft public moodNft;

    string public SAD_SVG_URI;
    string public HAPPY_SVG_URI;

    address USER = makeAddr("user");

    DeployMoodNft deployer;

    function setUp() external {
        deployer = new DeployMoodNft();
        moodNft = deployer.run();
        SAD_SVG_URI = deployer.svgToImageUri(vm.readFile("./img/sad.svg"));
        HAPPY_SVG_URI = deployer.svgToImageUri(vm.readFile("./img/happy.svg"));
        moodNft = new MoodNft(SAD_SVG_URI, HAPPY_SVG_URI);
    }

    function testViewTokenUriIntegration() public {
        vm.prank(USER);
        moodNft._mint();
        console.log(moodNft.tokenURI(0));
    }

    function testFlipTheMoodNft() public {
        vm.prank(USER);
        moodNft._mint();

        vm.prank(USER);
        moodNft.DynamicMood(0);
        string memory expectedTokenUri = string(
            abi.encodePacked(
                "data:application/json;base64,",
                Base64.encode(
                    bytes(
                        abi.encodePacked(
                            '{"name":"',
                            moodNft.name(),
                            '", "description": "An NFT that reflects Owner Mood.", "attributes": [{"trait_type": "moodiness", "value": 100}], "image":"',
                            SAD_SVG_URI,
                            '"}'
                        )
                    )
                )
            )
        );

        assertEq(keccak256(abi.encodePacked(moodNft.tokenURI(0))), keccak256(abi.encodePacked(expectedTokenUri)));
    }
}

