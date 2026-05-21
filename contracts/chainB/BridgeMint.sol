// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "./WrappedVaultToken.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract BridgeMint is Ownable {

    WrappedVaultToken public token;

    address public relayer;

    uint256 public nonce;

    mapping(uint256 => bool) public processedNonces;

    event Burned(
        address indexed user,
        uint256 amount,
        uint256 nonce
    );

    constructor(address _token) Ownable(msg.sender) {
        token = WrappedVaultToken(_token);
    }

    modifier onlyRelayer() {
        require(msg.sender == relayer, "Not relayer");
        _;
    }

    function setRelayer(address _relayer) external onlyOwner {
        relayer = _relayer;
    }

    function mintWrapped(
        address user,
        uint256 amount,
        uint256 _nonce
    ) external onlyRelayer {

        require(!processedNonces[_nonce], "Nonce used");

        processedNonces[_nonce] = true;

        token.mint(user, amount);
    }

    function burn(uint256 amount) external {

        token.transferFrom(msg.sender, address(this), amount);

        token.burn(address(this), amount);

        emit Burned(msg.sender, amount, nonce);

        nonce++;
    }
}