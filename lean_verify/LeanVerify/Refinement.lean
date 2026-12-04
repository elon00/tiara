import LeanVerify.Correctness
namespace LeanVerify
def tiaraInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tiaraMint tiaraInit 2 (2 * tiaraUnitCostWei)).isSome = true := by decide
example : tiaraMint { tiaraInit with locked := 2 } 1 tiaraUnitCostWei = none := by decide
example : tiaraAcceptOwner tiaraInit 0 = none := by decide
end LeanVerify
