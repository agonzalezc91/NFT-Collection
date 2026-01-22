# MARNFTCollection — ERC721 NFT Collection (Foundry)

This repository contains a minimal ERC721 NFT collection contract and a Foundry deployment script.

- **Contract:** `MARNFTCollection.sol`
- **Deployment Script:** `DeployNFTCollection.s.sol` (Foundry `Script`)

---

## Overview

### MARNFTCollection (ERC721)
A basic NFT collection with:

- **Limited supply** (`totalSupply`)
- **Public mint** (`mint()`)
- **Safe minting** via `_safeMint`
- **Token URI** built from a configurable `baseUri`:
  - `tokenURI = baseUri + tokenId + ".json"`

State variables:
- `currentTokenId` (tracks the next tokenId to mint)
- `totalSupply` (max amount of NFTs)
- `baseUri` (base IPFS URI)

Mint rule:
- Minting is allowed only while `currentTokenId < totalSupply` (otherwise it reverts with `"Sold out"`).

### Deploy Script (Foundry)
The deployment script deploys the NFT collection with the following parameters:

- Name: `Blockchain accelerator NFT`
- Symbol: `MARNFT`
- Total supply: `2`
- Base URI (IPFS):
  - `ipfs://bafybeiaiecw2umb46pm5ouimn6iz4rkhsgju7mlgg5jhuhcmouxxgihsiy/`

The script uses an environment variable `PRIVATE_KEY` to broadcast the deployment transaction.

---

## Minting

Anyone can mint by calling:

- `mint()`  
Each call mints one NFT to `msg.sender` using the current token id, then increments the counter.

Token IDs start at `0` and increment by 1.

---

## Token URI Format

For a token id `tokenId`, the contract returns:

- `baseUri + tokenId + ".json"`

Example:
- `ipfs://.../0.json`
- `ipfs://.../1.json`

---

## Deploying with Foundry

### Requirements
- Foundry installed (`forge`)
- OpenZeppelin installed as a dependency
- A `.env` file (or environment variable) with `PRIVATE_KEY`

### Environment
Create a `.env` file in the project root:

    PRIVATE_KEY=your_private_key_here

(Use a private key with testnet funds if deploying to a test network.)

### Install dependencies (if needed)
If you are using Foundry dependencies:

    forge install OpenZeppelin/openzeppelin-contracts

### Build
    forge build

### Deploy
Example command (replace with your desired RPC and network):

    forge script script/DeployNFTCollection.s.sol:DeployNFTCollection \
      --rpc-url <RPC_URL> \
      --broadcast

---

## Notes

- The contract uses OpenZeppelin ERC721 and OpenZeppelin `Strings` library.
- Minting uses `_safeMint` to support minting to contracts that implement `ERC721Receiver`.

---

## Author

Personal learning project built as part of a journey into Solidity and Web3 development.
