import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

const BridgeModule = buildModule("BridgeModule", (m) => {

  // Relayer address (using first Hardhat account for now)
  const relayer = m.getParameter(
    "relayer",
    "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  );

  // Deploy Bridge contract
  const bridge = m.contract("Bridge", [relayer]);

  return { bridge };
});

export default BridgeModule;