-- Grounded in dario-amodei-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def dario_amodei_aiUnitCostWei : Nat := 1
def dario_amodei_aiMaxCap : Nat := 10000
def dario_amodei_aiDecimals : Nat := 9
inductive DarioAmodeiAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
