# Prior Art and Attribution

**Author:** Richard Patterson  
**Date:** 2026-07-07

## Summary

This document establishes the prior art record and implementation history for the x402-Solana Extension as originated by Richard Patterson.

---

## Base Standard

The x402 open standard was launched by Coinbase and the x402 Foundation in May 2025. It defines an HTTP-native payment protocol using the HTTP 402 status code, enabling instant stablecoin micropayments for APIs, applications, and AI agents. The upstream standard and its reference implementation are maintained at:

- **Specification:** [x402.org](https://x402.org)
- **Repository:** [x402-foundation/x402](https://github.com/x402-foundation/x402)

---

## Richard Patterson's Prior Art on Solana

### 1. HTTP 402 Payment-Gated Swap Routing (Jupiter v6)

**Repository:** [`De-ASI-INTERFACE/rp-jup-aggregator-v6`](https://github.com/De-ASI-INTERFACE/rp-jup-aggregator-v6)  
**Identifier:** `RP-DEASI-JUP-2026-0619-001`  
**Date:** 2026-06-19  
**Language:** TypeScript  
**Description:**

Richard Patterson designed and implemented a Jupiter v6 executioner that gates swap routing access behind HTTP 402 payments using SPL tokens on Solana. This constitutes the first known implementation of the x402 payment-gating pattern on the Solana blockchain, extending the base x402 standard — which was originally specified in an EVM/stablecoin context — to the Solana/SPL token ecosystem.

Key architectural contributions:
- SPL token transfer as the payment settlement mechanism for HTTP 402 gating.
- Jupiter v6 swap route delivery as the gated resource.
- On-chain transaction signature as the `X-PAYMENT` proof header value.
- Facilitator verification logic adapted for Solana RPC confirmation semantics.

### 2. QTI Protocol — Emissions and Staking Infrastructure

**Repository:** [`De-ASI-INTERFACE/qti-emissions-controller`](https://github.com/De-ASI-INTERFACE/qti-emissions-controller)  
**Identifier:** `RP-DEASI-EMISSIONS-2026-0627-001`  
**Description:** Squads-gated, rate-limited SPL token minting program demonstrating Patterson's broader Solana protocol architecture practice.

### 3. Solana DeFi Protocol Core

**Repository:** [`De-ASI-INTERFACE/solana-defi-protocol-core`](https://github.com/De-ASI-INTERFACE/solana-defi-protocol-core) *(private)*  
**Description:** Production-grade Solana DeFi core including CPAMM, staking, multi-sig governance, and SPL token launcher — the infrastructure context in which x402 payment gating was developed.

### 4. Legion Core Specification

**Repository:** [`De-ASI-INTERFACE/legion-core-specification`](https://github.com/De-ASI-INTERFACE/legion-core-specification)  
**Description:** Related protocol specification work by Patterson, establishing the broader formal verification and attribution practice of which this extension is a part.

---

## Attribution Statement

The x402-Solana Extension — comprising the SPL-token payment request schema, Facilitator verification logic, replay prevention model, and Lean 4 formal invariants defined in this repository — was **originated and authored by Richard Patterson**.

All derivative implementations, research, and audits that build on this extension layer should cite this specification and acknowledge Patterson as the originator.
