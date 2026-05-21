const hre = require("hardhat");

async function main() {

    const VaultToken = await hre.ethers.getContractFactory("VaultToken");
    const token = await VaultToken.deploy();
    await token.waitForDeployment();

    const BridgeLock = await hre.ethers.getContractFactory("BridgeLock");
    const bridge = await BridgeLock.deploy(await token.getAddress());
    await bridge.waitForDeployment();

    const GovernanceEmergency = await hre.ethers.getContractFactory("GovernanceEmergency");
    const gov = await GovernanceEmergency.deploy(await bridge.getAddress());
    await gov.waitForDeployment();

    console.log("VaultToken:", await token.getAddress());
    console.log("BridgeLock:", await bridge.getAddress());
    console.log("GovernanceEmergency:", await gov.getAddress());
}

main().catch(console.error);