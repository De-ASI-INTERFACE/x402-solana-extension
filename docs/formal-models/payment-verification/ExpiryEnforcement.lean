-- x402-Solana — Expiry Enforcement
-- Author: Richard Patterson
-- Date: 2026-07-07
-- Part of: x402-Solana Extension Specification v1.0.0

import X402Solana.Shared.Types

namespace X402Solana.PaymentVerification

open X402Solana

/-- A payment request is valid (not expired) at a given time iff
    the current time is strictly before the expiry timestamp. -/
def requestNotExpired
    (req  : PaymentRequest)
    (now  : Timestamp) : Prop :=
  now < req.expiry

/-- Theorem: An expired request must be rejected. -/
theorem expired_request_rejected
    (req : PaymentRequest)
    (now : Timestamp)
    (h   : ¬requestNotExpired req now) :
    now ≥ req.expiry := by
  simp [requestNotExpired] at h
  exact h

/-- Theorem: A non-expired request has a future expiry. -/
theorem valid_request_has_future_expiry
    (req : PaymentRequest)
    (now : Timestamp)
    (h   : requestNotExpired req now) :
    req.expiry > now := by
  exact h

end X402Solana.PaymentVerification
