-- x402-Solana — Replay Prevention
-- Author: Richard Patterson
-- Date: 2026-07-07
-- Part of: x402-Solana Extension Specification v1.0.0

import X402Solana.Shared.Types

namespace X402Solana.PaymentVerification

open X402Solana

/-- A payment proof is fresh (not replayed) iff its signature
    does not appear in the Facilitator's spent-signature registry. -/
def proofIsFresh
    (proof : PaymentProof)
    (state : FacilitatorState) : Prop :=
  proof.signature ∉ state.spentSignatures

/-- Recording a signature marks it as spent. -/
def recordSpent
    (proof : PaymentProof)
    (state : FacilitatorState) : FacilitatorState :=
  { state with spentSignatures := proof.signature :: state.spentSignatures }

/-- Theorem: After recording, the signature is no longer fresh. -/
theorem recorded_signature_not_fresh
    (proof : PaymentProof)
    (state : FacilitatorState) :
    ¬proofIsFresh proof (recordSpent proof state) := by
  simp [proofIsFresh, recordSpent]

/-- Theorem: Recording one signature does not affect freshness of others. -/
theorem other_signatures_unaffected
    (proof other : PaymentProof)
    (state : FacilitatorState)
    (hne : proof.signature ≠ other.signature)
    (hfresh : proofIsFresh other state) :
    proofIsFresh other (recordSpent proof state) := by
  simp [proofIsFresh, recordSpent]
  intro h
  cases h with
  | head => exact hne rfl
  | tail _ hmem => exact hfresh hmem

end X402Solana.PaymentVerification
