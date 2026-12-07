import LeanVerify.Correctness
namespace LeanVerify
def lynx_optics_indexerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lynx_optics_indexerMint lynx_optics_indexerInit 2 (2 * lynx_optics_indexerUnitCostWei)).isSome = true := by decide
example : lynx_optics_indexerMint { lynx_optics_indexerInit with locked := 2 } 1 lynx_optics_indexerUnitCostWei = none := by decide
example : lynx_optics_indexerAcceptOwner lynx_optics_indexerInit 0 = none := by decide
end LeanVerify
