-- Grounded in whispr-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def whispr_gateUnitCostWei : Nat := 100000
def whispr_gateMaxCap : Nat := 10000
def whispr_gateDecimals : Nat := 18
inductive WhisprGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
