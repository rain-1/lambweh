import Binary

open Scan
def omegaBits := "010001101000011010"
def omegaCert := "B " ++ omegaBits ++ " 0 -1"
def testCert := "Twos 0100010110000110000110110100000011100111010 r,r0,r,r1,r1,r10,r100,r,r,r0,r0,r,r1,r"

-- The 18-bit core check must fail if the lone divergence is omitted.
#guard !checked 18 ""
#guard checked 18 omegaCert
#guard (loadDB (omegaCert ++ "\n" ++ omegaCert)).isNone
#guard (loadDB "B 0010 0 -1").isNone
#guard (loadDB "Twos 0010 -").isNone
#guard (loadDB (testCert ++ ",r")).isNone
#guard (loadDB testCert).isSome
#guard (readClosed "10").isNone
#guard (readClosed "00100").isNone
#guard (readClosed "001x").isNone
#guard (binary (portfolio (fun _ => omegaCert)) omegaBits) == some false
#guard (binary (portfolio (fun _ => "")) "0010") == some true
#guard (binary (portfolio (fun _ => "")) (enc mystery)).isNone

-- Corrupt the index deliberately. A valid normal proof for a different source
-- must never transfer to omega, even if the lookup key has been replaced.
def mismatch : Bool := Id.run do
  let some db := loadDB testCert | return false
  let some p := db["0100010110000110000110110100000011100111010"]? | return false
  let some t := readClosed omegaBits | return false
  return (fetch (db.insert omegaBits p) 0 t).isNone
#guard mismatch

-- A real incompatibility in the pinned Limb serializer. Both lines go
-- through exactly the same Lean verifier.
#guard (loadDB "BRy L 00010100011010000101100101100011010001010 00 0 0").isNone
#guard (loadDB "BRy L 00010100011010000101100101100011010001010 r00 0 0").isSome
