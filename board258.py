"""Reconcile full holdouts and check witness syntax for note 258."""
from collections import Counter
from lift219 import read, blc, ROOT

A = "01000110100001100110000111000000111100111010"
C = "010001101000011001011000000001111100111101010"
P = "0100011010000101100001011000000111001110101010"
T = "01000101101010000101100001011000000111001110101010"


def main():
    if not __debug__:
        raise ValueError("assertions required")
    decided = set()
    for ledger in ["archive47/decisions", "round218/transfer", "round219/copies49"] + [
            "round219/hits"+str(i) for i in range(227,258,5)]:
        decided.update(read(ledger))
    panels = {44: {A:"halt"}, 45: {C:"halt"}}
    for bits, path in [(46,"round219/remaining46_227"), (47,"round219/remaining47_257"),
                       (48,"rankings/remaining48"), (49,"round218/remaining49"),
                       (50,"rankings/remaining50")]:
        panels[bits] = {s:r["head"] for s,r in read(path).items()
                        if s not in decided and r["full"]=="unknown"}
    assert tuple(map(len,panels.values()))==(1,1,5,3,907,489,4013)
    for bits, group in panels.items():
        assert all(len(s)==bits and blc.encode(blc.parse(s))==s for s in group)
        assert set(group.values()) <= {"halt","unknown"}
        padded = {"00"+s for s in panels.get(bits-2,{})}
        print(bits,len(group),Counter(group.values()),"padded",len(group.keys() & padded))
    assert "00"+A in panels[46] and "00"+C in panels[47]
    d = (((1,(1,0)),),)
    l = (((0,d),0),)
    s = (((0,l),0),)
    assert blc.parse(P)==(((0,0),),s) and len(P)==46
    assert blc.parse(T)==((((0,0),0),),s) and len(T)==50
    assert T not in panels[50]
    assert "full "+T+" halt iter" in (ROOT/"thin/thin50.txt").read_text().splitlines()


if __name__=="__main__":
    main()
