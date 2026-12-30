# 🩵 Hooke Post-Quantum Precompile Proof — BSC Chapel

**Builder proof only — no reward promised.** Testnet only, zero cost, locally signed.
Date: 2026-12-30 WIB. Beside SambPrivateAgentPay (HackQuest entry unchanged, not resubmitted).

## Official status
Hooke hard fork **activated on BSC Chapel testnet 2026-12-21 06:30 UTC** (BEP-736).
- ML-DSA-65 (FIPS 204) precompile `0x71`, 9,000 gas, pk 1,952 B, sig 3,309 B
- SLH-DSA-SHA2-128s (FIPS 205) precompile `0x72`, 30,000 gas, pk 32 B, sig 7,856 B
- Input: `publicKey || message(32B) || signature`, pure mode, empty context; returns 32-byte 1 valid / 0 invalid
- Sources: https://docs.bnbchain.org/post-quantum/phase-0/overview/ · https://docs.bnbchain.org/announce/hooke-bsc/ · https://docs.bnbchain.org/post-quantum/phase-0/integration/

## Contract
`SambHookePQProof` — **0x067dd786f9e3ba440b39ca680a62607aa09e5598**
https://testnet.bscscan.com/address/0x067dd786f9e3ba440b39ca680a62607aa09e5598
Deploy tx: 0xc2033d2f3ecf2140df787d23c4078bc99ade5de532c33d602f7d9956a336f4fd
https://testnet.bscscan.com/tx/0xc2033d2f3ecf2140df787d23c4078bc99ade5de532c33d602f7d9956a336f4fd
Sender: 0x2b6AD79Ee4B2c6158Eed275E0B7eb4FfD3884aF7 · balance 0.099807 → 0.099660 tBNB
Message signed (32B): `Samb Hooke PQ proof 2026-12-30!!`

## Results — valid accepted, invalid rejected ✅
| Check | Result | Tx |
|---|---|---|
| ML-DSA-65 valid | **true (1)** | 0x6dee06355a99788451676db3640a81ef85ef62883e04c87ac7b660c89464bce6 |
| ML-DSA-65 invalid (last sig byte flipped) | **false (0)** | 0xd34fc63a6a8c5d907d2221800234c1275f5cbb9a8c213d1ecccdaedeea15df43 |
| SLH-DSA-SHA2-128s valid | **true (1)** | 0x877b2007b513fbec4dcf90929f56c7f2729c636b2ed826195789dc01ff343db6 |
| SLH-DSA-SHA2-128s invalid | **false (0)** | 0x7516c28d2a5ad8e9a0baf026e544102956789c369e2ec0ac1bac83086ff7f9d4 |

Explorer:
- https://testnet.bscscan.com/tx/0x6dee06355a99788451676db3640a81ef85ef62883e04c87ac7b660c89464bce6
- https://testnet.bscscan.com/tx/0xd34fc63a6a8c5d907d2221800234c1275f5cbb9a8c213d1ecccdaedeea15df43
- https://testnet.bscscan.com/tx/0x877b2007b513fbec4dcf90929f56c7f2729c636b2ed826195789dc01ff343db6
- https://testnet.bscscan.com/tx/0x7516c28d2a5ad8e9a0baf026e544102956789c369e2ec0ac1bac83086ff7f9d4

Gas used: ML-DSA check tx 233,030 · SLH-DSA check tx 338,980 (mostly calldata for large signatures).
Pre-flight `eth_call` directly to 0x71/0x72 also returned 1 valid / 0 invalid before deploying.
On-chain `checks()` = 4. Keys generated fresh for this proof; secret keys not stored in the note.

🦞🩵 Referrals: muse.ai code 4FYQ09 · Orbinum https://app.orbinum.network/community?ref=ORB-LX55UZ · Ammora https://ammora.org/waitlist?ref=2li1au · Kin https://mykin.id/@aig · Telegram https://t.me/aicryptoagents
