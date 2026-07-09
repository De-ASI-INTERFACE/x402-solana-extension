import Lake
open Lake DSL

-- x402-Solana Extension — Lean 4 Build Configuration
-- Author: Richard Patterson
-- Date: 2026-07-07
-- Version: 1.0.0

package «X402Solana» where
  name := "X402Solana"
  version := "1.0.0"
  description := "Lean 4 formal models for the x402-Solana Extension: \
    HTTP 402 Payment-Gated Routing on Solana. \
    Originated and authored by Richard Patterson."
  keywords := #["solana", "x402", "http402", "payment", "formal-verification", "lean4", "defi"]
  homepage := "https://github.com/De-ASI-INTERFACE/x402-solana-extension"
  license := "MIT"
  authors := #["Richard Patterson <https://github.com/De-ASI-INTERFACE>"]

require mathlib from git
  "https://github.com/leanprover-community/mathlib4" @ "v4.14.0"

@[default_target]
lean_lib «X402Solana» where
  roots := #[`X402Solana]
  globs := #[.submodules `X402Solana]
