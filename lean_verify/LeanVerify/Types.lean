-- Grounded in luster (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lusterUnitCostWei : Nat := 1
def lusterMaxCap : Nat := 10000
def lusterDecimals : Nat := 9
inductive LusterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
