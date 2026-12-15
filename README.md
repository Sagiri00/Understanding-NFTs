# MoodNft (Foundry)

An on-chain dynamic ERC-721 NFT built and tested with Foundry, featuring Base64-encoded SVG artwork, dynamic JSON metadata via tokenURI, mood toggling with DynamicMood(uint256), and a live deployment on the Ethereum Sepolia testnet.

## Overview

- Contract: MoodNft (ERC-721)
- Features:
  - On-chain SVG and Base64-encoded JSON metadata generation (tokenURI(uint256))
  - Minting new NFTs via mintNft()
  - Dynamic mood switching between states via DynamicMood(uint256)
  - Unit and integration test coverage with Foundry (forge test), including local Anvil and Sepolia fork testing
- Sepolia Deployment (chainid: 11155111):
  - Contract Address: 0xd781dbfc50e76137d2cd1b8084c0c432dce0be68

## Prerequisites

- Foundry (forge, cast, anvil)
- A Sepolia RPC URL (SEPOLIA_RPC_URL)
- A dedicated testnet wallet private key (PRIVATE_KEY) funded with Sepolia ETH
- Optional: Etherscan API key (ETHERSCAN_API_KEY) for contract verification

## Project Setup

1. Clone the repository and enter the directory:
git clone https://github.com/Sagiri00/NFTs-f26.git
cd NFTs-f26

2. Install dependencies and build the project:
forge install
forge build

3. Create a .env file in the project root (do not commit .env to Git):
SEPOLIA_RPC_URL="https://eth-sepolia.g.alchemy.com/v2/YOUR_API_KEY"
PRIVATE_KEY="0xYOUR_SEPOLIA_TEST_WALLET_PRIVATE_KEY"
ETHERSCAN_API_KEY="YOUR_ETHERSCAN_API_KEY"

Load environment variables before running commands:
set -a && source .env && set +a

## Testing

Run the local test suite:
forge test

Run tests with detailed gas and call traces:
forge test -vvv

Run tests against a Sepolia fork:
forge test --fork-url "$SEPOLIA_RPC_URL"

## Deployment

### Local Anvil

Start a local node in one terminal:
anvil

Deploy using forge script against http://localhost:8545:
forge script script/DeployMoodNft.s.sol:DeployMoodNft \
  --rpc-url http://localhost:8545 \
  --private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80 \
  --broadcast

### Sepolia Testnet

Dry-run first (no broadcast):
forge script script/DeployMoodNft.s.sol:DeployMoodNft \
  --rpc-url "$SEPOLIA_RPC_URL" \
  --private-key "$PRIVATE_KEY"

Broadcast to Sepolia (add --verify --etherscan-api-key "$ETHERSCAN_API_KEY" if desired):
forge script script/DeployMoodNft.s.sol:DeployMoodNft \
  --rpc-url "$SEPOLIA_RPC_URL" \
  --private-key "$PRIVATE_KEY" \
  --broadcast

## Interacting with the Deployed Sepolia Contract

Contract address on Sepolia: 0xd781dbfc50e76137d2cd1b8084c0c432dce0be68

### 1. Mint an NFT
cast send 0xd781dbfc50e76137d2cd1b8084c0c432dce0be68 "mintNft()" \
  --private-key "$PRIVATE_KEY" \
  --rpc-url "$SEPOLIA_RPC_URL"

### 2. Flip the Mood (DynamicMood)
cast send 0xd781dbfc50e76137d2cd1b8084c0c432dce0be68 "DynamicMood(uint256)" 0 \
  --private-key "$PRIVATE_KEY" \
  --rpc-url "$SEPOLIA_RPC_URL"

### 3. Check Owner and tokenURI
cast call 0xd781dbfc50e76137d2cd1b8084c0c432dce0be68 "ownerOf(uint256)" 0 \
  --rpc-url "$SEPOLIA_RPC_URL"

cast call 0xd781dbfc50e76137d2cd1b8084c0c432dce0be68 "tokenURI(uint256)" 0 \
  --rpc-url "$SEPOLIA_RPC_URL"

Decode the Base64 JSON payload from tokenURI(0):
cast call 0xd781dbfc50e76137d2cd1b8084c0c432dce0be68 "tokenURI(uint256)" 0 \
  --rpc-url "$SEPOLIA_RPC_URL" | sed 's/^"data:application\/json;base64,//;s/"$//' | base64 -d; echo ""

## Key Lessons & Troubleshooting Notes

- JSON / tokenURI Alignment: Keep multiline/template strings in MoodNft.sol and test expectations aligned down to newlines and brackets so keccak256 hash checks match.
- cast call vs. cast send: Use cast call for read-only (view/pure) functions and cast send with --private-key for state-changing transactions.
- Function Signatures: Pass parameter types in signatures (e.g., "DynamicMood(uint256)") and provide arguments separately (0).
- .env Formatting: Quote values cleanly without extra spaces around = and verify variables load without syntax warnings.
- Fork & Deployment Context: 0xd781dbfc50e76137d2cd1b8084c0c432dce0be68 is deployed on Sepolia (11155111); when running against forks with ffi = false, avoid relying on local broadcast lookups that expect FFI or local files.

### Run Your Shortcuts
Run format, build, and test in one go:

```shell
make check
Run checks and push with a commit message:
```

```shell
make push m="add basic erc721 contract"
```