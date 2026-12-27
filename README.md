# SambPrivateAgentPay

Confidential AI-agent payments on BNB Smart Chain testnet with Zama FHE.

- Encrypted payer budgets and agent earnings (`euint64`)
- Insufficient budget pays encrypted zero via `FHE.select` — no amount leak
- Agent can grant an auditor decrypt access without moving funds
- Addresses, timing and job ids are public: confidentiality, not anonymity
- Testnet demo ledger, no real funds

Contract (BSC testnet 97): `0x144f9B4CB51C228047bD37e1384B897753428CC2`
https://testnet.bscscan.com/address/0x144f9B4CB51C228047bD37e1384B897753428CC2

Deploy tx: https://testnet.bscscan.com/tx/0x31ebced861d57f2453055c327c84b766b7c1fad462b18bf7ad2cc10aed8b53ae

Doorway: https://shisangmoebie.github.io/BNBPrivacy/

## Run
```bash
npm install
npx hardhat test
```
MIT
