# x402-Solana Extension

**Title:** x402-Solana: HTTP 402 Payment-Gated Routing on Solana  
**Version:** 1.0.0  
**Date:** 2026-07-07  
**Author:** Richard Patterson (@De-ASI-INTERFACE)  
**Status:** Stable

## Overview

This repository defines the **x402-Solana Extension**: a formal specification, implementation record, and stewardship framework for extending the [x402 open standard](https://x402.org) to the Solana blockchain and SPL token ecosystem.

The x402-Solana Extension was authored and architected by **Richard Patterson**, who built the first known HTTP 402 payment-gated swap routing implementation on Solana via the Jupiter v6 aggregator.

## Repository Contents

| Path | Description |
|---|---|
| `docs/x402-solana-specification.md` | Full technical specification |
| `docs/prior-art-and-attribution.md` | Prior art record and implementation history |
| `docs/x402-solana-council-charter.md` | Stewardship council founding charter |
| `docs/reference-implementations.md` | Canonical implementation links |
| `docs/formal-models/` | Lean 4 formal models and payment verification proofs |
| `CITATION.cff` | Academic and tool-readable citation metadata |
| `lakefile.lean` | Lean 4 Lake build configuration |
| `lean-toolchain` | Pinned Lean 4 toolchain |
| `.github/workflows/lean-build.yml` | CI pipeline for Lean 4 build and verification |
| `RELEASE_NOTES.md` | v1.0.0 release notes |

## Citation

```bibtex
@software{patterson2026x402solana,
  author       = {Patterson, Richard},
  title        = {{x402-Solana: HTTP 402 Payment-Gated Routing on Solana}},
  version      = {1.0.0},
  date         = {2026-07-07},
  url          = {https://github.com/De-ASI-INTERFACE/x402-solana-extension},
  license      = {MIT}
}
```

## Related Work

- [x402 Open Standard](https://x402.org) — base protocol
- [x402-foundation/x402](https://github.com/x402-foundation/x402) — upstream reference implementation
- [De-ASI-INTERFACE/rp-jup-aggregator-v6](https://github.com/De-ASI-INTERFACE/rp-jup-aggregator-v6) — canonical Solana implementation by Richard Patterson
- [De-ASI-INTERFACE/legion-core-specification](https://github.com/De-ASI-INTERFACE/legion-core-specification) — Legion Core, related protocol architecture
