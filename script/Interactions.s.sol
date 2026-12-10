// SPDX-License-Identifier: MIT

pragma solidity 0.8.24;

import {Script} from "forge-std/Script.sol";
import {DevOpsTools} from "lib/foundry-devops/src/DevOpsTools.sol";
import {BasicNft} from "src/BasicNft.sol";

contract MintBasicNft is Script {
    string public constant Wolf = "ipfs://bafybeibuje5jcerbjzh7g5e4cmxnyc3bnesxemz7bcu4u4vlwpwe3bwuxi";

    function run() external {
        address getMostRecentDeploy = DevOpsTools.get_most_recent_deployment("BasicNft", block.chainid);
        mintNFTOnContract(getMostRecentDeploy);
    }

    function mintNFTOnContract(address contractAddress) public {
        vm.startBroadcast();
        BasicNft(contractAddress).mintNFT(Wolf);
        vm.stopBroadcast();
    }
}
