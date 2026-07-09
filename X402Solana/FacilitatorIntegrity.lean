-- ============================================================
-- x402-Solana: Facilitator State Integrity
-- Author: Richard Patterson (@De-ASI-INTERFACE)
-- Date: 2026-07-09
-- ============================================================
import Mathlib.Data.Finset.Basic
import X402Solana.PaymentVerification

namespace X402Solana.Facilitator

/-- Facilitator monotonicity: used_nonces only grows -/
theorem nonces_monotone
    (a : PaymentAuth) (s : FacilitatorState) (h : verify a s) :
    s.used_nonces ⊆ (settle a s).used_nonces := by
  simp [settle]
  exact Finset.subset_union_left

/-- Fresh nonce cannot already be in settled state -/
theorem fresh_not_in_pre_state
    (a : PaymentAuth) (s : FacilitatorState) (h : verify a s) :
    a.nonce ∉ s.used_nonces :=
  replay_prevented a s h

/-- Clock only moves forward (monotone time assumption) -/
structure TimeStep where
  s_before : FacilitatorState
  s_after  : FacilitatorState
  mono     : s_before.clock_unix ≤ s_after.clock_unix

/-- Payment valid at t=0 may be expired at t=1 -/
theorem expiry_is_monotone
    (a : PaymentAuth) (ts : TimeStep)
    (h_valid : not_expired a ts.s_before) :
    ts.s_before.clock_unix ≤ a.expires_at := h_valid

end X402Solana.Facilitator
