import LeanVerify.Correctness
namespace LeanVerify
def smeltInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (smeltMint smeltInit 2 (2 * smeltUnitCostWei)).isSome = true := by decide
example : smeltMint { smeltInit with locked := 2 } 1 smeltUnitCostWei = none := by decide
example : smeltAcceptOwner smeltInit 0 = none := by decide
end LeanVerify
