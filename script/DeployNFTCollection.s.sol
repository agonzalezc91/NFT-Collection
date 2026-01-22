// SPDX-License-Identifier: MIT

pragma solidity 0.8.30;

import {Script} from "forge-std/Script.sol";
import {MARNFTCollection} from "src/MARNFTCollection.sol";

contract DeployNFTCollection is Script {
    function run() external returns (MARNFTCollection) {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);

        string memory name_ = "Blockchain accelerator NFT";
        string memory symbol_ = "MARNFT";
        uint256 totalSupply_ = 2;
        string
            memory baseUri_ = "ipfs://bafybeiaiecw2umb46pm5ouimn6iz4rkhsgju7mlgg5jhuhcmouxxgihsiy/";

        MARNFTCollection nftcollection = new MARNFTCollection(
            name_,
            symbol_,
            totalSupply_,
            baseUri_
        );
        vm.stopBroadcast();
        return nftcollection;
    }
}
