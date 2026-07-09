-- ============================================================
-- x402-Solana: Jupiter v6 Routing Invariants
-- Author: Richard Patterson (@De-ASI-INTERFACE)
-- Date: 2026-07-09
-- ============================================================
import Mathlib.Data.Nat.Basic
import X402Solana.PaymentVerification

namespace X402Solana.Jupiter

/-- Jupiter swap route record -/
structure SwapRoute where
  input_mint     : Nat
  output_mint    : Nat
  amount_in      : Nat
  min_amount_out : Nat  -- slippage-protected minimum
  deriving Repr

/-- Combined payment + route authorization -/
structure GatedSwap where
  auth  : PaymentAuth
  route : SwapRoute
  deriving Repr

/-- Route is only valid if payment is verified -/
def route_authorized
    (gs : GatedSwap) (s : FacilitatorState) : Prop :=
  verify gs.auth s

/-- Amount routing is sane: min_out > 0, amount_in matches payment -/
def route_sane (gs : GatedSwap) : Prop :=
  0 < gs.route.min_amount_out ∧
  gs.auth.amount = gs.route.amount_in

/-- Full gated swap predicate -/
def gated_swap_valid (gs : GatedSwap) (s : FacilitatorState) : Prop :=
  route_authorized gs s ∧ route_sane gs

theorem gated_swap_requires_payment
    (gs : GatedSwap) (s : FacilitatorState)
    (h : gated_swap_valid gs s) :
    gs.auth.nonce ∉ s.used_nonces :=
  replay_prevented gs.auth s h.1

end X402Solana.Jupiter
