-- Grounded in globalsecure-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def globalsecure_gateUnitCostWei : Nat := 100000
def globalsecure_gateMaxCap : Nat := 10000
def globalsecure_gateDecimals : Nat := 18
inductive GlobalsecureGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
