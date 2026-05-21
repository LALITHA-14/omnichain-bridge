const hre = require("hardhat");

async function main() {

    // Deploy WrappedVaultToken
    const WrappedVaultToken = await hre.ethers.getContractFactory("WrappedVaultToken");
    const token = await WrappedVaultToken.deploy();
    await token.waitForDeployment();

    // Deploy BridgeMint
    const BridgeMint = await hre.ethers.getContractFactory("BridgeMint");
    const bridge = await BridgeMint.deploy(await token.getAddress());
    await bridge.waitForDeployment();

    // Set BridgeMint address in token
    await token.setBridgeMint(await bridge.getAddress());

    // Deploy GovernanceVoting
    const GovernanceVoting = await hre.ethers.getContractFactory("GovernanceVoting");
    const gov = await GovernanceVoting.deploy();
    await gov.waitForDeployment();

    // Print addresses
    console.log("WrappedVaultToken:", await token.getAddress());
    console.log("BridgeMint:", await bridge.getAddress());
    console.log("GovernanceVoting:", await gov.getAddress());
}

main().catch((error) => {
    console.error(error);
    process.exitCode = 1;
});