import LeanVerify.Transitions
namespace LeanVerify
def charles_h_bennett_aiCurvePrice (supply : Nat) : Nat :=
  charles_h_bennett_aiInitialPrice + charles_h_bennett_aiSlope * supply
end LeanVerify
