// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/utils/Pausable.sol";

contract BridgeLock is Ownable, Pausable {

    IERC20 public token;
    address public relayer;

    uint256 public nonce;

    mapping(uint256 => bool) public processedNonces;

    event Locked(
        address indexed user,
        uint256 amount,
        uint256 nonce
    );

    event Unlocked(
        address indexed user,
        uint256 amount,
        uint256 nonce
    );

    constructor(address _token) Ownable(msg.sender) {
        token = IERC20(_token);
    }

    modifier onlyRelayer() {
        require(msg.sender == relayer, "Not relayer");
        _;
    }

    function setRelayer(address _relayer) external onlyOwner {
        relayer = _relayer;
    }

    function lock(uint256 amount) external whenNotPaused {
        require(amount > 0, "Invalid amount");

        token.transferFrom(msg.sender, address(this), amount);

        emit Locked(msg.sender, amount, nonce);

        nonce++;
    }

    function unlock(
        address user,
        uint256 amount,
        uint256 _nonce
    ) external onlyRelayer {

        require(!processedNonces[_nonce], "Nonce used");

        processedNonces[_nonce] = true;

        token.transfer(user, amount);

        emit Unlocked(user, amount, _nonce);
    }

    function pauseBridge() external onlyRelayer {
        _pause();
    }

    function unpauseBridge() external onlyOwner {
        _unpause();
    }
}