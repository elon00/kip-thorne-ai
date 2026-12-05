import LeanVerify.Correctness
namespace LeanVerify
def kip_thorne_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (kip_thorne_aiDisburse kip_thorne_aiInitReserve 7 200).isSome = true := by decide
example : kip_thorne_aiDisburse kip_thorne_aiInitReserve 9 200 = none := by decide
example : kip_thorne_aiDisburse kip_thorne_aiInitReserve 7 600 = none := by decide
end LeanVerify
