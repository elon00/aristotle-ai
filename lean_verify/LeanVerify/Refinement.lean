import LeanVerify.Correctness
namespace LeanVerify
def aristotle_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (aristotle_aiDisburse aristotle_aiInitReserve 7 200).isSome = true := by decide
example : aristotle_aiDisburse aristotle_aiInitReserve 9 200 = none := by decide
example : aristotle_aiDisburse aristotle_aiInitReserve 7 600 = none := by decide
end LeanVerify
