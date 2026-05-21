require("dotenv").config();

const { ethers } = require("ethers");

async function main() {

    console.log("Relayer Started...");

    // Chain A provider
    const providerA = new ethers.JsonRpcProvider("http://127.0.0.1:8545");

    // Chain B provider
    const providerB = new ethers.JsonRpcProvider("http://127.0.0.1:9545");

    // Wallet
    const wallet = new ethers.Wallet(
        "0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80",
        providerB
    );

    console.log("Connected Wallet:", wallet.address);

    console.log("Watching bridge events...");

    // Dummy interval for demo
    setInterval(() => {
        console.log("Relayer running...");
    }, 5000);
}

main().catch((error) => {
    console.error(error);
});