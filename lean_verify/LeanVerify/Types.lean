-- Grounded in bitbrid (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bitbridUnitCostWei : Nat := 1
def bitbridMaxCap : Nat := 10000
def bitbridDecimals : Nat := 9
inductive BitbridErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
