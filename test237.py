"""Concrete small probes independent of the capacity recurrences."""
from layers236 import seed, G, K, X, lam, T, check, split
from search222 import head_step


def reaches(t, goal):
    for _ in range(5000):
        if t == goal:
            return
        if t is None:
            break
        t = head_step(t)
    raise AssertionError("probe did not return")


def test():
    for case, c in [(359,2), (360,2), (430,1), (459,1), (488,1), (489,1)]:
        a = seed(case)
        for i in range(4):
            reaches((a,K(X,c)),X)
            t = a,X
            for _ in range(5000):
                h,args = split(t)
                if h == X:
                    break
                t = head_step(t)
            check(h==X and len(args)==c)
            a = G(case,a)
            c = c+1 if case in (430,459) else 3*c-2 if case==360 else 2*c
    for case in (399,412,480):
        a = seed(case)
        for i in range(3):
            if case==480:
                a = lam(T,((a,T),K(T)))
            reaches((a,K(a)),a)
            if case!=480:
                a = G(case,a)
    print("capacity and reset checks passed")


if __name__=="__main__":
    test()
