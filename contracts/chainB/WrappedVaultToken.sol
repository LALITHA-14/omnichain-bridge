// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract WrappedVaultToken is ERC20, Ownable {

    address public bridgeMint;

    constructor() ERC20("Wrapped Vault Token", "WVT") Ownable(msg.sender) {}

    modifier onlyBridgeMint() {
        require(msg.sender == bridgeMint, "Not bridge");
        _;
    }

    function setBridgeMint(address _bridge) external onlyOwner {
        bridgeMint = _bridge;
    }

    function mint(address user, uint256 amount) external onlyBridgeMint {
        _mint(user, amount);
    }

    function burn(address user, uint256 amount) external onlyBridgeMint {
        _burn(user, amount);
    }
}