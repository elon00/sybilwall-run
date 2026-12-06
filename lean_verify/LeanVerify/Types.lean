-- Grounded in sybilwall-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sybilwall_runUnitCostWei : Nat := 100000
def sybilwall_runMaxCap : Nat := 10000
def sybilwall_runDecimals : Nat := 18
inductive SybilwallRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
