import LeanVerify.Correctness
namespace LeanVerify
def augurx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (augurx_runMint augurx_runInit 2 (2 * augurx_runUnitCostWei)).isSome = true := by decide
example : augurx_runMint { augurx_runInit with locked := 2 } 1 augurx_runUnitCostWei = none := by decide
example : augurx_runAcceptOwner augurx_runInit 0 = none := by decide
end LeanVerify
