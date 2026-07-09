-- x402-Solana Basic | Author: Richard Patterson (@De-ASI-INTERFACE)
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Nat.Basic

namespace X402Solana

/-- Payment authorization for Solana x402 SPL Token gates -/
structure PaymentAuth where
  nonce      : Nat  -- memo nonce
  amount     : Nat  -- token amount (u64 lamports)
  expires_at : Nat  -- Unix timestamp
  deriving Repr, DecidableEq

/-- Facilitator state -/
structure FacilitatorState where
  used_nonces : Finset Nat
  block_time  : Nat
  deriving Repr

def verify (a : PaymentAuth) (s : FacilitatorState) : Prop :=
  a.nonce ∉ s.used_nonces ∧ s.block_time ≤ a.expires_at

theorem solana_replay_prevented
    (a : PaymentAuth) (s : FacilitatorState) (h : verify a s)
    : a.nonce ∉ s.used_nonces := h.1

theorem solana_not_expired
    (a : PaymentAuth) (s : FacilitatorState) (h : verify a s)
    : s.block_time ≤ a.expires_at := h.2

end X402Solana
