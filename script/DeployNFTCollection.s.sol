// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {Script} from "forge-std/Script.sol";
import {NewNFTCollection} from "../src/NewNFTCollection.sol";

contract DeployNFTCollection is Script {
    // Deployment script content would go here
    function run() external returns (NewNFTCollection) {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);

        string memory name_ = "NFT Denver Collection";
        string memory symbol_ = "NDC";
        uint256 totalSupply_ = 2;
        string memory baseUri_ = "ipfs://bafybeickkgcxernmcqifq3fnm4sa7sxzv3yc46ae5m5g67cjbvwkdegib4/";
        NewNFTCollection nftCollection = new NewNFTCollection(name_, symbol_, totalSupply_, baseUri_);

        vm.stopBroadcast();
        return nftCollection;
    }
}
