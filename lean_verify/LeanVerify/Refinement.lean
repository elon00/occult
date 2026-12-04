import LeanVerify.Correctness
namespace LeanVerify
def occultInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (occultMint occultInit 2 (2 * occultUnitCostWei)).isSome = true := by decide
example : occultMint { occultInit with locked := 2 } 1 occultUnitCostWei = none := by decide
example : occultAcceptOwner occultInit 0 = none := by decide
end LeanVerify
