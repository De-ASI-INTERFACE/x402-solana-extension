-- ============================================================
-- x402-Solana: Payment Verification Formal Proofs
-- Author: Richard Patterson (@De-ASI-INTERFACE)
-- Date: 2026-07-09
-- Chain: Solana / SPL Token / Jupiter v6
-- ============================================================
import Mathlib.Data.Finset.Basic
import Mathlib.Data.Nat.Basic
import Mathlib.Logic.Basic

namespace X402Solana

/-- SPL token payment authorization record -/
structure PaymentAuth where
  nonce         : Nat    -- unique u64 nonce
  amount        : Nat    -- lamports or token base units
  expires_at    : Nat    -- Unix timestamp (seconds)
  source_mint   : Nat    -- SPL mint address (simplified as Nat)
  deriving Repr, DecidableEq

/-- On-chain Facilitator program state -/
structure FacilitatorState where
  used_nonces   : Finset Nat
  clock_unix    : Nat    -- Solana Clock sysvar unix_timestamp
  deriving Repr

-- ── Core Predicates ──────────────────────────────────────────

/-- Payment has not expired per Solana clock -/
def not_expired (a : PaymentAuth) (s : FacilitatorState) : Prop :=
  s.clock_unix ≤ a.expires_at

/-- Nonce has never been used in this Facilitator account -/
def nonce_fresh (a : PaymentAuth) (s : FacilitatorState) : Prop :=
  a.nonce ∉ s.used_nonces

/-- Amount is non-zero (no zero-value payment attacks) -/
def amount_positive (a : PaymentAuth) : Prop :=
  0 < a.amount

/-- Full verification predicate: all invariants must hold -/
def verify (a : PaymentAuth) (s : FacilitatorState) : Prop :=
  not_expired a s ∧ nonce_fresh a s ∧ amount_positive a

-- ── Theorems ─────────────────────────────────────────────────

/-- Theorem 1: Verified payment prevents replay attack -/
theorem replay_prevented
    (a : PaymentAuth) (s : FacilitatorState) (h : verify a s) :
    a.nonce ∉ s.used_nonces := h.2.1

/-- Theorem 2: Verified payment is within expiry window -/
theorem within_expiry
    (a : PaymentAuth) (s : FacilitatorState) (h : verify a s) :
    s.clock_unix ≤ a.expires_at := h.1

/-- Theorem 3: Verified payment has positive amount -/
theorem positive_amount
    (a : PaymentAuth) (s : FacilitatorState) (h : verify a s) :
    0 < a.amount := h.2.2

/-- Theorem 4: Settlement marks nonce as used (state transition) -/
def settle (a : PaymentAuth) (s : FacilitatorState) : FacilitatorState :=
  { s with used_nonces := s.used_nonces ∪ {a.nonce} }

theorem settled_nonce_used
    (a : PaymentAuth) (s : FacilitatorState) (h : verify a s) :
    a.nonce ∈ (settle a s).used_nonces := by
  simp [settle, Finset.mem_union, Finset.mem_singleton]

/-- Theorem 5: Settlement prevents future replay -/
theorem post_settlement_replay_blocked
    (a : PaymentAuth) (s : FacilitatorState) (h : verify a s) :
    a.nonce ∈ (settle a s).used_nonces ∧
    ¬a.nonce ∉ (settle a s).used_nonces := by
  constructor
  · exact settled_nonce_used a s h
  · simp [settle, Finset.mem_union, Finset.mem_singleton]

end X402Solana
