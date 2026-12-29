"""Exhaust a six-letter family with the symbolic solver of note 241."""
from itertools import product
from probe241 import X, Y, I, K, lam, apply, synthesize, seed, check
from blc import encode


def main():
    seen = set()
    hits = []
    letters = [X, Y, I, K(X), K(Y), K(I)]
    for length in range(1,6):
        for word in product(letters, repeat=length):
            g = lam(Y,apply(Y,word))
            f = lam(X,(X,g))
            check(f not in seen)
            seen.add(f)
            table = synthesize(f)
            if table:
                source = encode((((0,0),),f))
                hits.append((len(source),table))
                print(len(source),table,source)
    check(seed(397) in seen and len(seen)==9330)
    check(sorted(hits)==[(47,(2,1)),(48,(2,1)),(52,(1,1)),(54,(1,1))])
    print("tried",len(seen),"proved",len(hits))


if __name__=="__main__":
    main()
