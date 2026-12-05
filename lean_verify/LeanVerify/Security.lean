import LeanVerify.Invariants
namespace LeanVerify
theorem kenneth_g_wilson_ai_curve_price_nonzero (supply : Nat) :
    kenneth_g_wilson_aiCurvePrice supply > 0 := by
  unfold kenneth_g_wilson_aiCurvePrice kenneth_g_wilson_aiInitialPrice
  omega

theorem kenneth_g_wilson_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : kenneth_g_wilson_aiDisburse st caller amt = none := by
  simp [kenneth_g_wilson_aiDisburse, hAuth]

theorem kenneth_g_wilson_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : kenneth_g_wilson_aiDisburse st caller amt = none := by
  unfold kenneth_g_wilson_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
