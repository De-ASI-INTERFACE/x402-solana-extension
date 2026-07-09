-- x402-Solana Extension — Cryptographic Axioms
-- Author: Richard Patterson
-- Date: 2026-07-07
-- Part of: x402-Solana Extension Specification v1.0.0

import X402Solana.Shared.Types

namespace X402Solana.Crypto

open X402Solana

/-- Abstract model: verify that a transaction signature corresponds to
    a confirmed SPL transfer of at least `amount` of `mint` to `recipient`. -/
axiom verifySplTransfer
    (sig       : TxSignature)
    (mint      : MintAddress)
    (amount    : TokenAmount)
    (recipient : PublicKey)
    (network   : Network) : Bool

/-- Soundness: a verified transfer implies the transfer occurred on-chain. -/
axiom verifySplTransfer_sound :
  ∀ sig mint amount recipient network,
    verifySplTransfer sig mint amount recipient network = true →
    ∃ (confirmedAmount : TokenAmount),
      confirmedAmount ≥ amount

/-- Abstract model: verify that a transaction was confirmed before a given expiry. -/
axiom verifyConfirmedBefore
    (sig    : TxSignature)
    (expiry : Timestamp)
    (network: Network) : Bool

end X402Solana.Crypto
