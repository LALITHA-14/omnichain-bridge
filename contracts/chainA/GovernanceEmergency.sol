// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "./BridgeLock.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract GovernanceEmergency is Ownable {

    BridgeLock public bridge;
    address public relayer;

    constructor(address _bridge) Ownable(msg.sender) {
        bridge = BridgeLock(_bridge);
    }

    modifier onlyRelayer() {
        require(msg.sender == relayer, "Not relayer");
        _;
    }

    function setRelayer(address _relayer) external onlyOwner {
        relayer = _relayer;
    }

    function executeEmergencyPause() external onlyRelayer {
        bridge.pauseBridge();
    }
}