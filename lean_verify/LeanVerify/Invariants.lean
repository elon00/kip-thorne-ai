import LeanVerify.Transitions
namespace LeanVerify
def kip_thorne_aiCurvePrice (supply : Nat) : Nat :=
  kip_thorne_aiInitialPrice + kip_thorne_aiSlope * supply
end LeanVerify
