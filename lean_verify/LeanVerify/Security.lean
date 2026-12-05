import LeanVerify.Invariants
namespace LeanVerify
theorem charles_h_bennett_ai_curve_price_nonzero (supply : Nat) :
    charles_h_bennett_aiCurvePrice supply > 0 := by
  unfold charles_h_bennett_aiCurvePrice charles_h_bennett_aiInitialPrice
  omega

theorem charles_h_bennett_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : charles_h_bennett_aiDisburse st caller amt = none := by
  simp [charles_h_bennett_aiDisburse, hAuth]

theorem charles_h_bennett_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : charles_h_bennett_aiDisburse st caller amt = none := by
  unfold charles_h_bennett_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
