import LeanVerify.Transitions
namespace LeanVerify
def kenneth_g_wilson_aiCurvePrice (supply : Nat) : Nat :=
  kenneth_g_wilson_aiInitialPrice + kenneth_g_wilson_aiSlope * supply
end LeanVerify
