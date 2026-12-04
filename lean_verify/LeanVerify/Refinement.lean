import LeanVerify.Correctness
namespace LeanVerify
def bitbridInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bitbridMint bitbridInit 2 (2 * bitbridUnitCostWei)).isSome = true := by decide
example : bitbridMint { bitbridInit with locked := 2 } 1 bitbridUnitCostWei = none := by decide
example : bitbridAcceptOwner bitbridInit 0 = none := by decide
end LeanVerify
