"""Discover a periodic index table for the even-seed family. See note 264c."""
from blc import parse
from archive_bounds import numeral
from extra234 import step
from lift219 import check, read
from refine import bounded
from search260 import numeral as church

TRIPLE = (((0,0),0),)


def derive(row,i,j):
    """The equation for x_i acting on a block of x_j, abstracting lengths."""
    def orbit(r,u):
        check(r>0 and u>=0)
        for _ in range(4):
            u = row(r,u)
        check(row(r,row(r,u))==u)
        return u

    k = row(i-1,0) if i>1 else 0
    if not k:
        return orbit(j,i-1) if j else i-1
    u = orbit(k,j)
    return orbit(u,i-1) if u else i-1


def sample(limit):
    entries = {}
    def old(i,j):
        return entries[i,j]

    for h in range(1,limit+1):
        for i,j in ([(h,j) for j in range(h)] + [(i,h) for i in range(1,h+1)]):
            entries[i,j] = derive(old,i,j)
    return entries


def key(i,j,period):
    return (-1 if i==1 else i%period, -1 if j==0 else j%period)


def values(i,j):
    return 0,i-1,j-1


def fit(entries,period):
    options = {}
    for (i,j),v in entries.items():
        cell = key(i,j,period)
        allowed = {l for l,a in enumerate(values(i,j)) if a==v}
        options.setdefault(cell,{0,1,2}).intersection_update(allowed)
        if not options[cell]:
            return
    if len(options)==(period+1)**2:
        # Prefer zero when a special boundary makes the expressions identical.
        return {k:min(v) for k,v in options.items()}


def certify(period,table):
    def row(i,j):
        check(i>0 and j>=0)
        return values(i,j)[table[key(i,j,period)]]

    # Branches depend on residues and tests for 0 and 1 only.
    # Up to 14 decrements. Separate the two large sets to test identity.
    high_i = range(17+20*period,17+21*period)
    high_j = range(17+40*period,17+41*period)
    check(min(high_i)-14 > 16 and min(high_j)-14 > max(high_i))
    for i in [*range(1,17), *high_i]:
        for j in [*range(17), *high_j]:
            check(0<=row(i,j)<max(i,j))
            check(derive(row,i,j)==row(i,j))
    return row


def discover(limit=24):
    entries = sample(limit)
    for p in range(1,9):
        table = fit(entries,p)
        if table:
            return p,table,certify(p,table)
    raise ValueError("No period in the search range")


def recognize(t):
    """A positive even seed is a certificate for this shape. Otherwise unknown."""
    for _ in range(9):
        if not bounded(t):
            return
        if type(t)==tuple and len(t)==2 and type(t[0])==tuple and len(t[0])==2:
            x = t[1]
            if t[0]==(x,x):
                try:
                    d = x[0][0][0][0][1]
                except (TypeError,IndexError):
                    return
                if x==(((((1,d),0),1),),):
                    c = numeral(d)
                    if c and c%2==0:
                        return c
        t = step(t)
        if t is None:
            return


def verify():
    p,table,row = discover()
    check(p==4)
    for c in range(1,13):
        d = church(c)
        x = (((((1,d),0),1),),)
        check(recognize((TRIPLE,x))==(c if c%2==0 else None))
        check(recognize((TRIPLE,(((((1,d),0),0),),))) is None)
    check(recognize((TRIPLE,(0,))) is None)
    hits = {int(r["row"]):c for b,r in read("archive50/remaining48").items()
            if (c:=recognize(parse(b)))}
    check(hits=={404:2})
    return p,table


if __name__=="__main__":
    p,table = verify()
    print("period",p,"columns: 0, then positive indices by residue")
    for a in range(-1,p):
        print("first" if a==-1 else a,*["0ij"[table[a,b]] for b in range(-1,p)])
