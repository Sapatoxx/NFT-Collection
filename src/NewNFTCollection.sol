// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "../lib/openzeppelin-contracts/contracts/token/ERC721/ERC721.sol";
import {Strings} from "../lib/openzeppelin-contracts/contracts/utils/Strings.sol";

contract NewNFTCollection is ERC721 {
    using Strings for uint256; //A esta librería la usamos para convertir uint256 a string (tenemos que declarar que vamos a usar la liberería Strings para uint256)

    //Variables
    uint256 public currentTokenId; //0 by default
    uint256 public totalSupply;
    string public baseUri;

    //Events
    event MintNFT(address userAddress_, uint256 tokenId_);

    constructor(string memory name_, string memory symbol_, uint256 totalSupply_, string memory baseUri_)
        ERC721(name_, symbol_)
    {
        totalSupply = totalSupply_;
        baseUri = baseUri_;
    }

    function mint() external {
        require(currentTokenId < totalSupply, "Sold out"); //Comprobamos que no se ha alcanzado el totalSupply, si es así, lanzamos el mensaje de error "Sold out"
        _safeMint(msg.sender, currentTokenId);
        uint256 id = currentTokenId;
        currentTokenId++;
        emit MintNFT(msg.sender, id);
    }

    function _baseURI() internal view virtual override returns (string memory) {
        return baseUri;
    }

    function tokenURI(uint256 tokenId) public view virtual override returns (string memory) {
        _requireOwned(tokenId);

        string memory baseURI = _baseURI();
        return bytes(baseURI).length > 0 ? string.concat(baseURI, tokenId.toString()) : ".json";
    }
}
