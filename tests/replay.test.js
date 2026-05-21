const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("Replay Protection", function () {

    it("Should prevent double mint", async function () {

        const Wrapped = await ethers.getContractFactory("WrappedVaultToken");
        const wrapped = await Wrapped.deploy();

        const Bridge = await ethers.getContractFactory("BridgeMint");
        const bridge = await Bridge.deploy(await wrapped.getAddress());

        await wrapped.setBridgeMint(await bridge.getAddress());

        const [owner] = await ethers.getSigners();

        await bridge.setRelayer(owner.address);

        await bridge.mintWrapped(owner.address, 100, 1);

        await expect(
            bridge.mintWrapped(owner.address, 100, 1)
        ).to.be.reverted;
    });
});