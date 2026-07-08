# Release Notes — v1.0.0

**Title:** x402-Solana: HTTP 402 Payment-Gated Routing on Solana  
**Version:** 1.0.0  
**Date:** 2026-07-07  
**Author:** Richard Patterson (@De-ASI-INTERFACE)

---

## Summary

First stable, versioned release of the x402-Solana Extension repository. Establishes a canonical, machine-verifiable, and institutionally attributed record of the x402-Solana protocol extension as originated and authored by Richard Patterson.

---

## Contents

| File | Description |
|---|---|
| `docs/x402-solana-specification.md` | Full technical specification |
| `docs/prior-art-and-attribution.md` | Prior art record and implementation history |
| `docs/x402-solana-council-charter.md` | Stewardship council charter |
| `docs/reference-implementations.md` | Canonical implementation links |
| `docs/formal-models/` | Lean 4 payment verification proofs |
| `CITATION.cff` | Academic citation metadata |
| `lakefile.lean` + `lean-toolchain` | Lean 4 v4.14.0 + Mathlib4 build config |
| `.github/workflows/lean-build.yml` | CI: automated Lean 4 build and theorem verification |

---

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

---

## Tag Instructions

```bash
git clone https://github.com/De-ASI-INTERFACE/x402-solana-extension
cd x402-solana-extension
git pull origin main
git tag -a v1.0.0 HEAD -m "x402-Solana Extension v1.0.0 — Richard Patterson"
git push origin v1.0.0
```

Then publish at: https://github.com/De-ASI-INTERFACE/x402-solana-extension/releases/new

---

## Attribution

All artifacts in this release were originated and authored by Richard Patterson (@De-ASI-INTERFACE).
