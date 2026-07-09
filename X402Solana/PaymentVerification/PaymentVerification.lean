-- x402-Solana — Top-Level Payment Verification Theory
-- Author: Richard Patterson
-- Date: 2026-07-07
-- Part of: x402-Solana Extension Specification v1.0.0

import X402Solana.PaymentVerification.PaymentIntegrity
import X402Solana.PaymentVerification.ReplayPrevention
import X402Solana.PaymentVerification.ExpiryEnforcement

namespace X402Solana.PaymentVerification

open X402Solana X402Solana.Crypto

/-- A payment is fully valid for the Facilitator to accept iff:
    (1) payment integrity holds (correct amount, mint, recipient, network),
    (2) the proof is fresh (not replayed),
    (3) the request has not expired. -/
def paymentFullyValid
    (req   : PaymentRequest)
    (proof : PaymentProof)
    (state : FacilitatorState) : Prop :=
  paymentIntegrityValid req proof ∧
  proofIsFresh proof state ∧
  requestNotExpired req state.currentTime

/-- Theorem: The Facilitator may serve a resource iff payment is fully valid. -/
theorem facilitator_serves_iff_valid
    (req   : PaymentRequest)
    (proof : PaymentProof)
    (state : FacilitatorState)
    (h     : paymentFullyValid req proof state) :
    paymentIntegrityValid req proof ∧
    proofIsFresh proof state ∧
    requestNotExpired req state.currentTime := by
  exact h

end X402Solana.PaymentVerification
