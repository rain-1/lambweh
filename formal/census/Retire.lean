import Longer
import Codec
open Scan BLC Term


def main : IO Unit := do
  let input ← IO.getStdin
  repeat
    let line ← input.getLine
    if line.isEmpty then break
    let s := line.trimAscii.toString
    let some (t, []) := decode 50 s.toList | throw (IO.userError s)
    if enc t != s then throw (IO.userError s)
    if !longer t then IO.println s
