-- Grounded in pandion-osprey-fisher (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pandion_osprey_fisherUnitCostWei : Nat := 100000
def pandion_osprey_fisherMaxCap : Nat := 10000
def pandion_osprey_fisherDecimals : Nat := 18
inductive PandionOspreyFisherErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
