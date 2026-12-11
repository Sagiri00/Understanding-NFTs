// SPDX-License-Identifier: MIT

pragma solidity 0.8.24;

import {Script} from "forge-std/Script.sol";
import {DevOpsTools} from "lib/foundry-devops/src/DevOpsTools.sol";
import {BasicNft} from "src/BasicNft.sol";

contract MintBasicNft is Script {
    string public constant Wolf =
        "https://gateway.pinata.cloud/ipfs/bafybeicpcnvbtzm2ljn5n2wapecv6or7oi2xpnomcj6evw7fzkj5vobawy/Wolf-baby-3.json";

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
