"""Recognize the hypotheses of the paper proofs in notes 12–14.

A match checks the syntax and some finite reduction identities. The inductions
and inequalities themselves are mathematical arguments, not machine proofs.
"""

from balance import X
from bb42 import source_term
from induction import apply, split
from nf_stacks import K
from nf_table import advance
from refine import beta


def family(source):
    return source_term(source, True)


D = family(r"\x.x x")
TRIPLE = family(r"\x.x x x")
E = family(r"\x.x (\y.x (x (\z.y)))")

# Every entry denotes the entire right operand in a self-application.
SELF = {
    "eta_left": r"\x.\z.x (\y.x (x (\u.y))) z",
    "eta_right": r"\x.x (\y.\z.x (x (\u.y)) z)",
    "discard": r"\x.\z.x (\y.x (x (\u.y) y))",
    "two_wrappers": r"\x.\z.x (\y.y (\v.y (y (\u.v))))",
    "compose": r"\x.x (\y.\z.x (y z)) (\a.\b.a)",
    "descent": r"\x.x (\y.\z.x (y (x (\u.z))))",
}
THREE = {
    "identity31": r"\x.\y.x y (x x (\u.y))",
    "forced_return": r"\x.\y.x (x (x y) (\u.y))",
    "rigid_cycle": r"\x.\y.y (y (\u.y) (x y))",
}


def verify_identity(f):
    l = (f, K(f))
    if advance(((l, l), K(K(X))), 31) != X:
        raise ValueError("identity")
    return 31


def lemma(t):
    if type(t) != tuple or len(t) != 2:
        return
    op, f = t
    if op == D:
        for key, s in SELF.items():
            if f == family(s):
                return key
        for key, s in [
            ("left_rigid", r"\v.\x.x (\y.x (v y (x y)))"),
            ("right_rigid", r"\v.\x.x (\y.x (y v (x y)))"),
        ]:
            if (f,) == family(s):
                return key
    if op == TRIPLE:
        for key, s in THREE.items():
            if f == family(s):
                if key == "identity31":
                    verify_identity(f)
                return key
    if t == family(r"(\x.x (\y.y) x) (\x.\y.y y x (\z.z y))"):
        return "swaps"
    if t == family(r"(\x.x (\y.x)) (\x.\y.x y (\z.z y) x)"):
        return "offset_swaps"
    if f == family(r"\x.\z.x (\y.x z y)") and op in [
        family(r"\x.x x x x"),
        family(r"\x.x (x x) x"),
    ]:
        return "expanded_two"


def proof(t):
    key = lemma(t)
    if key:
        return {"rule": "family", "lemma": key}
    # Head divergence of the same closed subterm in several open contexts.
    for j in range(7):
        h, args = split(t)
        if h == E and args and args[0] == E:
            return {"rule": "family", "lemma": "base", "cut": j}
        if type(h) == int:
            if len(args) != 1:
                return
            t = args[0]
        elif not args:
            t = beta(h[0], 0)
        else:
            t = apply(beta(h[0], args[0]), args[1:])
