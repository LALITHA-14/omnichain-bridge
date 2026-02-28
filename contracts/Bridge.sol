// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract Bridge {

    address public relayer;
    mapping(bytes32 => bool) public processed;

    event Locked(
        address indexed user,
        uint256 amount,
        uint256 targetChain
    );

    event Unlocked(
        address indexed user,
        uint256 amount,
        bytes32 txHash
    );

    constructor(address _relayer) {
        relayer = _relayer;
    }

    function lock(uint256 targetChain) external payable {
        require(msg.value > 0, "Send ETH");

        emit Locked(msg.sender, msg.value, targetChain);
    }

    function unlock(
        address user,
        uint256 amount,
        bytes32 txHash
    ) external {

        require(msg.sender == relayer, "Only relayer");
        require(!processed[txHash], "Already processed");

        processed[txHash] = true;

        payable(user).transfer(amount);

        emit Unlocked(user, amount, txHash);
    }
}