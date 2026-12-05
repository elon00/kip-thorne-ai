import LeanVerify.Invariants
namespace LeanVerify
theorem kip_thorne_ai_curve_price_nonzero (supply : Nat) :
    kip_thorne_aiCurvePrice supply > 0 := by
  unfold kip_thorne_aiCurvePrice kip_thorne_aiInitialPrice
  omega

theorem kip_thorne_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : kip_thorne_aiDisburse st caller amt = none := by
  simp [kip_thorne_aiDisburse, hAuth]

theorem kip_thorne_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : kip_thorne_aiDisburse st caller amt = none := by
  unfold kip_thorne_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
