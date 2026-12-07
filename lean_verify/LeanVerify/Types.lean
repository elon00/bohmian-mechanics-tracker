-- Grounded in bohmian-mechanics-tracker (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bohmian_mechanics_trackerUnitCostWei : Nat := 100000
def bohmian_mechanics_trackerMaxCap : Nat := 10000
def bohmian_mechanics_trackerDecimals : Nat := 18
inductive BohmianMechanicsTrackerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
