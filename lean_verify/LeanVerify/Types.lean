-- Grounded in tiara (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tiaraUnitCostWei : Nat := 1
def tiaraMaxCap : Nat := 10000
def tiaraDecimals : Nat := 9
inductive TiaraErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
