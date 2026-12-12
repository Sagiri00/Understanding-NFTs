// SPDX-License-Identifier: MIT

pragma solidity ^0.8.24;

import {ERC721} from "@openzepplin/contracts/token/ERC721/ERC721.sol";
import {Base64} from "@openzepplin/contracts/utils/Base64.sol";

contract MoodNft is ERC721 {
    error MoodNft__CantFlipMoodIfNotOwner();

    uint256 private s_tokenCounter;
    string private s_sadSVGImageUri;
    string private s_happySVGImageUri;

    mapping(uint256 => Mood) private s_tokenIdToMood;

    enum Mood {
        HAPPY,
        SAD
    }

    constructor(string memory sadSVGImageUri, string memory happySVGImageUri) ERC721("Mood NFT", "MN") {
        s_tokenCounter = 0;
        s_sadSVGImageUri = sadSVGImageUri;
        s_happySVGImageUri = happySVGImageUri;
    }

    function _mint() public {
        _safeMint(msg.sender, s_tokenCounter);
        s_tokenIdToMood[s_tokenCounter] = Mood.HAPPY;
        s_tokenCounter++;
    }

    function _baseURI() internal pure override returns (string memory) {
        // return "data:image/svg+xml;base64,";
        return "data:application/json;base64,";
    }

    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        string memory imageURI;
        if (s_tokenIdToMood[tokenId] == Mood.HAPPY) {
            imageURI = s_happySVGImageUri;
        } else {
            imageURI = s_sadSVGImageUri;
        }

        return (string(
                abi.encodePacked(
                    _baseURI(),
                    Base64.encode(
                        bytes(
                            abi.encodePacked(
                                '{"name":"',
                                name(),
                                '", "description": "An NFT that reflects Owner Mood.", "attributes": [{"trait_type": "moodiness", "value": 100}], "image":"data:image/svg+xml;base64,',
                                imageURI,
                                '"}'
                            )
                        )
                    )
                )
            ));
    }

    function DynamicMood(uint256 tokenId) public {
        if (!_isApprovedOrOwner(msg.sender, tokenId)) {
            revert MoodNft__CantFlipMoodIfNotOwner();
        }
        if (s_tokenIdToMood[tokenId] == Mood.HAPPY) {
            s_tokenIdToMood[tokenId] = Mood.SAD;
        } else {
            s_tokenIdToMood[tokenId] = Mood.HAPPY;
        }
    }
}
