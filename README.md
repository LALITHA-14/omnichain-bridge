\# Omnichain Bridge Security System



\## Project Overview



This project implements a secure omnichain token bridge using Solidity, Hardhat, Ethers.js, and Node.js. The system demonstrates secure token locking, minting, governance management, and relayer-based cross-chain communication between two simulated blockchain networks.



\---



\## Features



\- Cross-chain token bridge simulation

\- Secure token locking on Chain A

\- Wrapped token minting on Chain B

\- Governance voting contract

\- Emergency governance controls

\- Relayer service for bridge event monitoring

\- Replay attack prevention test setup

\- Hardhat local blockchain deployment



\---



\## Technologies Used



\- Solidity

\- Hardhat

\- Ethers.js

\- Node.js

\- OpenZeppelin Contracts

\- Docker (optional)



\---



\## Project Structure



```bash

contracts/

│

├── chainA/

│   ├── VaultToken.sol

│   ├── BridgeLock.sol

│   └── GovernanceEmergency.sol

│

├── chainB/

│   ├── WrappedVaultToken.sol

│   ├── BridgeMint.sol

│   └── GovernanceVoting.sol



scripts/

├── deployChainA.js

└── deployChainB.js



relayer/

├── relayer.js

├── db.js

└── Dockerfile



tests/

└── replay.test.js

```



\---



\## Installation



```bash

npm install

```



\---



\## Compile Contracts



```bash

npx hardhat compile

```



\---



\## Run Chain A



```bash

npx hardhat node --port 8545

```



\---



\## Run Chain B



```bash

npx hardhat node --port 9545

```



\---



\## Deploy Contracts



\### Chain A



```bash

npx hardhat run scripts/deployChainA.js --network localhost

```



\### Chain B



```bash

npx hardhat run scripts/deployChainB.js --network chainB

```



\---



\## Run Relayer



```bash

cd relayer

node relayer.js

```



\---



\## Run Tests



```bash

npx hardhat test

```



\---



\## Output Example



\- WrappedVaultToken deployed

\- BridgeMint deployed

\- GovernanceVoting deployed

\- Relayer connected successfully



\---



\## Future Enhancements



\- Real blockchain integration

\- Multi-signature governance

\- Decentralized relayer network

\- Advanced bridge security monitoring



\---



