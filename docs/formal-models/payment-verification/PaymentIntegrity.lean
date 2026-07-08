-- x402-Solana — Payment Integrity
-- Author: Richard Patterson
-- Date: 2026-07-07
-- Part of: x402-Solana Extension Specification v1.0.0

import X402Solana.Shared.Types
import X402Solana.Shared.Cryptography

namespace X402Solana.PaymentVerification

open X402Solana X402Solana.Crypto

/-- A payment proof satisfies the payment request's integrity constraints iff:
    (1) the SPL transfer is verified for the correct mint, amount, recipient, and network;
    (2) the transfer was confirmed before the request's expiry. -/
def paymentIntegrityValid
    (req   : PaymentRequest)
    (proof : PaymentProof) : Prop :=
  verifySplTransfer proof.signature req.mint req.amount req.recipient req.network = true ∧
  verifyConfirmedBefore proof.signature req.expiry req.network = true

/-- Theorem: A valid payment transfers at least the required amount
    to the correct recipient on the correct network. -/
theorem payment_transfers_required_amount
    (req   : PaymentRequest)
    (proof : PaymentProof)
    (h     : paymentIntegrityValid req proof) :
    verifySplTransfer proof.signature req.mint req.amount req.recipient req.network = true := by
  exact h.1

/-- Theorem: A valid payment was confirmed before the expiry. -/
theorem payment_confirmed_before_expiry
    (req   : PaymentRequest)
    (proof : PaymentProof)
    (h     : paymentIntegrityValid req proof) :
    verifyConfirmedBefore proof.signature req.expiry req.network = true := by
  exact h.2

end X402Solana.PaymentVerification
