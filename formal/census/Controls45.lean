import All45

open Scan Scan.Next
-- The first genuinely new negative packet is at raw size 29.
#guard !checked45 [] 29 ""
#guard checked45 [] 29 more29
#guard !checked45 [] 29 more31

-- Remove one necessary packet, hide an unanswered case, or add an extra exception.
#guard verifyExtra deferred frontier lastProofs
#guard !verifyExtra deferred frontier ""
#guard !verifyExtra deferred frontier.tail lastProofs
#guard !verifyExtra deferred (Delay.src :: frontier) lastProofs
#guard !verifyExtra deferred ("10" :: frontier) lastProofs
#guard bespoke.all (fun s => classify45 s == some false)
#guard panel.all (fun p => (classify45 p.1).isNone && !(seen p.1 (p.2-1)))
#guard (classify45 (enc mystery)).isNone
#guard (classify45 "10").isNone
#guard (classify45 "00100").isNone
#guard (classify45 ("00" ++ enc mystery)).isNone
#guard classify45 "0010" == some true
#guard classify45 "010001011001101000110000001110011100101101010" == some true
#guard classify45 "010100011010000110000001111001011011011100010" == some false
