"""Search for cycles after exposing a necessary subproblem. Note 223."""
from lift219 import read, blc
import eager_cycles as e
import shadow49 as s
from refine import simplify, bounded
from parametric_grade import develop, Limit


def panel():
    for name in ['round218/remaining46','round219/open47']:
        for t,r in read(name).items():
            yield int(r.get('specialist') or r['row'])+1000*(len(t)==46), blc.parse(t)


def variants(t):
    yield 'src', t
    for tag,op in [('s',simplify),('d',develop)]:
        v=t
        for i in range(1,7):
            try:
                v=op(v)
            except (Limit,ValueError,RecursionError):
                break
            if not bounded(v):
                break
            yield tag+str(i), v
    for b,i,m in s.variants(blc.encode(t)):
        yield m+str(i), blc.parse(b)


def search(item):
    i,t=item
    seen=set()
    for how,v in variants(t):
        if v in seen:
            continue
        seen.add(v)
        for budget,depth in [(12000,5000),(30000,200),(60000,24000)]:
            if depth==200 and e.relevant(v):
                continue
            p=e.decide(v,budget,depth)
            if p:
                print(i,how,budget,depth,p,flush=True)
                return


if __name__=='__main__':
    import multiprocessing as mp
    with mp.get_context('fork').Pool(2) as pool:
        pool.map(search,panel(),chunksize=1)
