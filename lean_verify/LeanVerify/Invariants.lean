import LeanVerify.Transitions
namespace LeanVerify
def aristotle_aiCurvePrice (supply : Nat) : Nat :=
  aristotle_aiInitialPrice + aristotle_aiSlope * supply
end LeanVerify
