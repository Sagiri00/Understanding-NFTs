// SPDX-License-Identifier: MIT

pragma solidity ^0.8.24;

contract Encoding {
    /* THIS HAS TO BE RUN ON REMIX TO UNDERSTAND EVM OPCODES */
    function encoding() public pure returns (string memory) {
        return
            string(abi.encodePacked("Hello ! ", "Very Exhausted and Sleepy."));
    }

    function encodeNumber() public pure returns (bytes memory) {
        bytes memory number = abi.encodePacked(uint256(1));
        return number;
    }

    function encodeString() public pure returns (bytes memory) {
        bytes memory someString = abi.encodePacked("Very Sleepy !");
        return someString;
    }
}
