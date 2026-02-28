import { HardhatUserConfig } from "hardhat/config";

// ✅ Load plugins FIRST
import "@nomicfoundation/hardhat-ethers";
import "@nomicfoundation/hardhat-ignition";

const config: HardhatUserConfig = {
  solidity: "0.8.28",

  networks: {
    chainA: {
      type: "http",
      url: "http://127.0.0.1:8545",
      chainId: 1111,
    },

    chainB: {
      type: "http",
      url: "http://127.0.0.1:9545",
      chainId: 2222,
    },
  },
};

export default config;