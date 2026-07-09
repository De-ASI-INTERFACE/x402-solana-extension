-- x402-Solana Extension — Shared Types
-- Author: Richard Patterson
-- Date: 2026-07-07
-- Part of: x402-Solana Extension Specification v1.0.0

namespace X402Solana

/-- A Solana public key, represented as a 32-byte array. -/
def PublicKey := ByteArray

/-- An SPL token mint address. -/
def MintAddress := PublicKey

/-- A Solana transaction signature (64 bytes, base58-encoded externally). -/
def TxSignature := ByteArray

/-- A token amount in base units (e.g., lamports or token atomic units). -/
def TokenAmount := Nat

/-- A Unix timestamp (seconds since epoch). -/
def Timestamp := Nat

/-- Solana network identifier. -/
inductive Network
  | mainnetBeta
  | devnet
  | localnet

/-- A structured x402-Solana payment request. -/
structure PaymentRequest where
  scheme    : String        -- must be "solana-spl"
  network   : Network
  mint      : MintAddress
  amount    : TokenAmount
  recipient : PublicKey
  memo      : Option String
  expiry    : Timestamp

/-- A payment proof submitted by the client. -/
structure PaymentProof where
  signature  : TxSignature
  submittedAt: Timestamp

/-- The Facilitator's verification state. -/
structure FacilitatorState where
  spentSignatures : List TxSignature  -- replay prevention registry
  currentTime     : Timestamp

end X402Solana
