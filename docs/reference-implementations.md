# Reference Implementations

**Author:** Richard Patterson  
**Date:** 2026-07-07

---

## Canonical Solana Implementation

### rp-jup-aggregator-v6

**Repository:** [`De-ASI-INTERFACE/rp-jup-aggregator-v6`](https://github.com/De-ASI-INTERFACE/rp-jup-aggregator-v6)  
**Identifier:** `RP-DEASI-JUP-2026-0619-001`  
**Language:** TypeScript  
**Description:** Jupiter v6 executioner implementing HTTP 402 payment-gated swap routing on Solana. First known implementation of x402 payment gating on the Solana/SPL ecosystem. Authored by Richard Patterson.  
**Status:** Production

---

## Supporting Infrastructure

### solana-defi-protocol-core

**Repository:** [`De-ASI-INTERFACE/solana-defi-protocol-core`](https://github.com/De-ASI-INTERFACE/solana-defi-protocol-core) *(private)*  
**Language:** TypeScript / Rust  
**Description:** Production DeFi protocol core (CPAMM, staking, multi-sig governance, SPL token launcher) — the infrastructure context in which x402-Solana was developed.

### qti-emissions-controller

**Repository:** [`De-ASI-INTERFACE/qti-emissions-controller`](https://github.com/De-ASI-INTERFACE/qti-emissions-controller)  
**Language:** Rust (Anchor)  
**Description:** Squads-gated SPL token minting program — demonstrates the broader Solana protocol architecture practice underlying x402-Solana payment facilitator design.

### rpc-infrastructure-attestation

**Repository:** [`De-ASI-INTERFACE/rpc-infrastructure-attestation`](https://github.com/De-ASI-INTERFACE/rpc-infrastructure-attestation)  
**Language:** Solidity / documentation  
**Description:** RPC node infrastructure evidence repository — underpins the Solana RPC confirmation semantics relied on by the x402-Solana Facilitator verification logic.

---

## Upstream x402 Standard

| Resource | URL |
|---|---|
| x402 Open Standard | [x402.org](https://x402.org) |
| x402 Foundation Repository | [x402-foundation/x402](https://github.com/x402-foundation/x402) |
| Coinbase x402 Launch | [coinbase.com/developer-platform/discover/launches/x402](https://www.coinbase.com/developer-platform/discover/launches/x402) |

---

## Related Protocol Work by Richard Patterson

| Repository | Description |
|---|---|
| [`legion-core-specification`](https://github.com/De-ASI-INTERFACE/legion-core-specification) | Legion Core: Merit Distribution and Zero-Metadata Communication |
| [`ed255222-pq`](https://github.com/De-ASI-INTERFACE/ed255222-pq) | Post-quantum signature profile (Lean 4 verified) |
| [`deasi-lean4`](https://github.com/De-ASI-INTERFACE/deasi-lean4) | DeASI deterministic state-transition framework |
| [`proof-of-history-whitepaper`](https://github.com/De-ASI-INTERFACE/proof-of-history-whitepaper) | Solana Proof of History formal specification |
