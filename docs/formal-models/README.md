# Formal Models — x402-Solana Extension (Lean 4)

**Author:** Richard Patterson  
**Date:** 2026-07-07  
**Framework:** Lean 4

This directory contains Lean 4 formal models and machine-checked proofs for the x402-Solana payment verification invariants.

## Directory Structure

```
docs/formal-models/
├── README.md
├── shared/
│   ├── Types.lean                  ← Base types: payment request, proof, facilitator state
│   ├── Cryptography.lean           ← Signature verification and SPL transfer axioms
│   └── X402Solana.lean             ← Unified top-level import
└── payment-verification/
    ├── PaymentIntegrity.lean       ← Payment amount and recipient invariants
    ├── ReplayPrevention.lean       ← Single-use signature invariant
    ├── ExpiryEnforcement.lean      ← Expiry timestamp invariant
    └── PaymentVerification.lean    ← Top-level verification theory
```

## Relationship to Prior Lean 4 Work

- [`De-ASI-INTERFACE/deasi-lean4`](https://github.com/De-ASI-INTERFACE/deasi-lean4) — foundational state-transition framework
- [`De-ASI-INTERFACE/deasi-lean4-qti-emissions-controller`](https://github.com/De-ASI-INTERFACE/deasi-lean4-qti-emissions-controller) — QTI emissions formal verification
- [`De-ASI-INTERFACE/ed255222-pq`](https://github.com/De-ASI-INTERFACE/ed255222-pq) — post-quantum signature formal verification
- [`De-ASI-INTERFACE/legion-core-specification`](https://github.com/De-ASI-INTERFACE/legion-core-specification) — Legion Core formal models (shared patterns)
