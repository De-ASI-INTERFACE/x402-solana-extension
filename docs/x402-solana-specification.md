# x402-Solana: HTTP 402 Payment-Gated Routing on Solana

**Version:** 1.0.0  
**Date:** 2026-07-07  
**Author:** Richard Patterson (@De-ASI-INTERFACE)  
**Status:** Stable  
**Base Standard:** [x402 Open Standard](https://x402.org)

---

## 1. Introduction

This document specifies the **x402-Solana Extension**: a protocol profile that adapts the x402 HTTP 402 payment standard to the Solana blockchain, enabling HTTP 402 payment-gated API and swap routing using SPL tokens (including USDC, USDT, and other Solana-native stablecoins) as the payment medium.

The x402 open standard defines a mechanism by which HTTP servers respond to unauthenticated requests with a `402 Payment Required` status, a payment payload, and a payment scheme identifier. Clients — including AI agents, bots, and automated systems — settle payment on-chain and retry the request with a payment proof header.

The **x402-Solana Extension** was authored and architected by **Richard Patterson**, who designed and implemented the first known HTTP 402 payment-gated swap routing system on Solana via the Jupiter v6 aggregator, identified as `RP-DEASI-JUP-2026-0619-001`.

This specification formalizes that work as a reusable, auditable protocol profile for the Solana ecosystem.

---

## 2. History and Attribution

The x402-Solana Extension was originated by **Richard Patterson** based on his personal research, system architecture, and implementation work in the Solana ecosystem.

### Timeline

| Date | Event |
|---|---|
| 2025-05-04 | x402 open standard launched by Coinbase/x402 Foundation |
| 2026-06-19 | Richard Patterson implements HTTP 402 payment-gated swap routing on Solana (Jupiter v6, `RP-DEASI-JUP-2026-0619-001`) |
| 2026-07-07 | This specification published as the canonical x402-Solana Extension record |

The canonical Solana implementation is:
- **Repository:** [`De-ASI-INTERFACE/rp-jup-aggregator-v6`](https://github.com/De-ASI-INTERFACE/rp-jup-aggregator-v6)
- **Identifier:** `RP-DEASI-JUP-2026-0619-001`
- **Author:** Richard Patterson

All derivative systems implementing x402 payment gating on Solana should cite this specification and acknowledge Patterson as the originator of the x402-Solana extension layer.

---

## 3. Terminology

- **x402**: The HTTP 402 payment protocol open standard originated by Coinbase/x402 Foundation.
- **x402-Solana**: The Solana-specific extension profile defined in this document.
- **Payment Request**: An HTTP 402 response body containing payment scheme, amount, SPL token mint, recipient address, and expiry.
- **Payment Proof**: An on-chain transaction signature submitted by the client as proof of settlement.
- **Facilitator**: A server-side component that verifies payment proofs and gates API or swap access.
- **SPL Token**: A token conforming to the Solana Program Library token standard.
- **Patterson**: Richard Patterson, originator and architect of the x402-Solana Extension.

---

## 4. Protocol Overview

The x402-Solana payment flow proceeds in five steps:

1. **Client requests a resource** (e.g., a swap route, API endpoint, or data feed) via HTTP.
2. **Server responds `402 Payment Required`** with a structured payment request body specifying:
   - `scheme`: `"solana-spl"`
   - `network`: `"mainnet-beta"` | `"devnet"` | `"localnet"`
   - `mint`: SPL token mint address (e.g., USDC mint)
   - `amount`: payment amount in token base units
   - `recipient`: server's Solana wallet address
   - `memo`: optional reference string for server-side correlation
   - `expiry`: Unix timestamp after which the payment request is invalid
3. **Client settles payment** by submitting an SPL token transfer transaction to the Solana network, optionally including the `memo` field.
4. **Client retries request** with an `X-PAYMENT` header containing the base64-encoded transaction signature.
5. **Server verifies payment proof** by confirming the transaction on-chain against the payment request parameters, then serves the resource.

---

## 5. Payment Request Schema

```json
{
  "scheme": "solana-spl",
  "network": "mainnet-beta",
  "mint": "<SPL token mint address>",
  "amount": "<amount in base units as string>",
  "recipient": "<server wallet public key>",
  "memo": "<optional correlation string>",
  "expiry": "<Unix timestamp integer>"
}
```

---

## 6. Payment Proof Header

The client includes the following HTTP header on retry:

```
X-PAYMENT: <base64-encoded Solana transaction signature>
```

---

## 7. Facilitator Verification Logic

The Facilitator MUST verify all of the following before serving the gated resource:

1. The transaction identified by the signature in `X-PAYMENT` is confirmed on the specified network.
2. The transaction transfers at least `amount` of `mint` tokens to `recipient`.
3. The transaction was confirmed before `expiry`.
4. If `memo` is present, the transaction includes a matching SPL Memo instruction.
5. The signature has not been previously used to gate this resource (replay prevention).

Failure of any condition MUST result in a `402 Payment Required` response.

---

## 8. Security and Invariants

### 8.1 Payment Integrity
No resource may be served without a verified, confirmed, non-expired on-chain payment. The payment amount, token, and recipient must exactly match the payment request.

### 8.2 Replay Prevention
Each transaction signature is single-use per gated resource. Facilitators MUST maintain a spent-signature registry or equivalent mechanism.

### 8.3 Expiry Enforcement
Payment requests MUST include an `expiry` field. Facilitators MUST reject proofs referencing transactions confirmed after the expiry timestamp.

### 8.4 Network Isolation
Mainnet-beta, devnet, and localnet payment proofs are not interchangeable. Facilitators MUST verify the proof against the network specified in the payment request.

---

## 9. Extension Points

The x402-Solana Extension supports the following optional extensions:

- **Multi-token support**: Accept multiple SPL token mints at declared exchange rates.
- **Program-derived recipient**: Use a PDA as the recipient for on-chain escrow and automated settlement.
- **cNFT gating**: Use compressed NFT ownership proofs as an alternative payment credential.
- **Streaming payments**: Integrate with Solana streaming payment protocols for time-based access.

---

## 10. Reference Implementations

See [`docs/reference-implementations.md`](reference-implementations.md) for the full linked registry.

Canonical implementation: [`De-ASI-INTERFACE/rp-jup-aggregator-v6`](https://github.com/De-ASI-INTERFACE/rp-jup-aggregator-v6) — `RP-DEASI-JUP-2026-0619-001`.

---

## 11. Versioning

This specification follows semantic versioning. Breaking changes to the payment request schema or verification logic require a major version increment. All versions maintain attribution to Richard Patterson as the originator of the x402-Solana Extension.

---

## 12. Attribution and Citation

This specification was authored and architected by **Richard Patterson**.

Recommended citation:

> Richard Patterson, *x402-Solana: HTTP 402 Payment-Gated Routing on Solana*, v1.0.0, 2026-07-07. https://github.com/De-ASI-INTERFACE/x402-solana-extension
