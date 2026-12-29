"""Report 209. Replay the Church Growth transfers and the new proof recipes.

python3 -B runtime_transfer49.py ../church-growth [--discover] > /tmp/transfer.csv
"""
import argparse
from collections import Counter
from contextlib import redirect_stdout
import csv
import json
from pathlib import Path
import sys
import tempfile

import blc
import call_table
import optional_returns as opt
import return_bounds as rb
import stack_induction as st
from algebra import free
from archive48 import contract
from nf_reduce import goals

ROOT = Path(__file__).resolve().parent
RESULTS = ROOT / 'results'
FIELDS = ('input', 'full', 'head', 'evidence', 'core', 'bound')


def read(path):
    with path.open() as f:
        return list(csv.DictReader(f, delimiter='\t' if path.suffix == '.tsv' else ','))


def require(ok, label):
    if not ok:
        raise ValueError(label)


def roster():
    lit = {r['input'] for r in read(RESULTS / 'archive47/literal49.csv')}
    terms = {r['input']: r['head'] for r in read(RESULTS / 'rankings/remaining49.csv')
             if r['full'] == 'unknown' and r['input'] not in lit}
    require(len(terms) == 2011 and len(lit) == 67, 'roster')
    return terms


def tables():
    import eager49, roots49, self49
    return list(map(eager49.compile_table,
                    [*eager49.TABLES, *roots49.TABLES, self49.CODE]))


def original(root, terms, add, checks, exe):
    """Check exact sources. No negative answers are inferred from absence."""
    import archive_bounds
    import check_round49, delay49, eager49, hits49, port49, relay49, roots49
    import round49, segment49, wrapper49
    from archive47 import stack_check
    from verify_61 import encode, parse

    def rows(name):
        for i, row in enumerate(read(root / f'results/{name}49.tsv'), 1):
            b = row['blc']
            if b in terms and row.get('full') != 'open':
                require(encode(parse(b)) == b, b)
                yield b, i, row

    seen = set()
    for b, i, r in rows('heads'):
        witness = tuple(map(int, r['witness'].split(',')))
        require(check_round49.replay(b, r['method'], witness), b)
        add(b, f"CG426/heads/{i}/{r['method']}", head='diverge')
        seen.add(b)

    for b, i, r in rows('round'):
        recipe = json.loads(r['proof'])
        require(round49.solve(i, b, exe, recipe) == recipe, b)
        kind = recipe[0]
        require(kind in ('wall', 'flow', 'returns'), b)
        key = f'CG426/round/{i}/{kind}'
        if kind == 'wall':
            add(b, key, bound='CG425')
        else:
            head = (recipe[1] == 'head' if kind == 'flow' else recipe[3] == 'head')
            extra = {94: ('block', 3), 96: ('lift', 6), 97: ('block', 3),
                     114: ('split', 4)}
            if i in extra:
                c, d = extra[i]
                require(opt.analyze(round49.programs(blc.parse(b))[c], d, True, 15000), b)
                head = True
            if i == 88:
                import lazy_flow
                require(lazy_flow.batch((exe, 'head', [26], 200000, [b])), b)
                head = True
            add(b, key, head='diverge' if head else '')
        seen.add(b)

    for b, i, r in rows('hits'):
        # Match the handwritten word, stack and relay lemmas on literal syntax.
        if i == 14:
            require(b == relay49.BITS, b)
            relay49.replay()
            add(b, 'CG407/relay', head='diverge')
        elif i in (2, 29, 31, 43):
            require(parse(b) == hits49.families()[i], b)
            add(b, f'CG404/hits/{i}', bound={2: 'H6', 43: 'exact150994954'}.get(i, ''))
        else:
            continue
        seen.add(b)

    for b, i, r in rows('eager'):
        t, path = eager49.prefix(b)
        require(path == r['prefix'] and checks[int(r['table'])-1](t), b)
        add(b, f"CG410/eager/{i}/{r['table']}")
        seen.add(b)

    for b, i, r in rows('port'):
        proof = port49.proofs(b)
        require(proof and json.loads(json.dumps(proof)) == json.loads(r['proofs']), b)
        h = delay49.scan(b).head if 'delay' in proof else ''
        add(b, f"CG419/port/{i}/{'-'.join(sorted(proof))}", head=h)
        seen.add(b)

    for b, i, r in rows('feedback-final'):
        if b not in seen:
            path, index = roots49.check(b, checks)
            add(b, f'CG414/feedback/{i}/{path}/{index}')
            seen.add(b)

    for b, i, r in rows('wrapper'):
        if b not in seen:
            t = wrapper49.simplify(parse(b))
            require(encode(t) == r['reduct'] and t[0] == hits49.D, b)
            kind = r['method']
            if kind == 'cycle-20k':
                u = blc.parse(encode(t))
                proof = call_table.search(u, False, 20000)
                require(proof and proof['rule'] == 'cyclic_calls'
                        and call_table.validate(u, proof), b)
            else:
                require(kind.startswith('table-')
                        and checks[int(kind.split('-')[1])-1]((t[1], t[1])), b)
            add(b, f'CG411/wrapper/{i}/{kind}')
            seen.add(b)

    for b, i, r in rows('permutations'):
        if b not in seen:
            require(b == segment49.check(2, 'bbba'), b)
            segment49.replay()
            add(b, 'CG429/segments/13', bound='CG429')
            seen.add(b)

    for i, r in enumerate(read(root / 'results/semantic-overlap.csv'), 1):
        b = r['input']
        if b in terms:
            if i == 20:
                require(b.startswith('00'), b)
                stack_check(b[2:])
                bound = 'H10+2'
            else:
                bound = archive_bounds.semantic(blc.parse(b))
                require(bound, b)
            add(b, f'CG432/overlap/{i}', bound=bound)
            seen.add(b)
    require(len(seen) == 227, 'exact transfers')

def variants(b, steps, width, parallel=False, source=True):
    """Short reducts of the source and of its one compulsory residual."""
    t = blc.parse(b)
    todo = [t] if source else []
    required = list(goals(t))
    if len(required) == 1:
        u, = required
        require(free(u) <= {0}, 'rigid quotient')
        todo.append((u,) if free(u) else u)
    seen = set()
    for v in todo:
        for mode in ([False, True] if parallel else [False]):
            u = v
            for _ in range(steps+1):
                bits = blc.encode(u)
                if len(bits) > width:
                    break
                if bits not in seen:
                    seen.add(bits)
                    yield bits
                u = contract(u, mode)


def failed_return(program, core, depth, mode, budget):
    import eager49
    from verify_61 import parse
    try:
        if mode == 'full':
            return opt.analyze(program, depth, False, budget)
        require(mode in ('strict', 'eager') and eager49.relevant(parse(core)), core)
        require(all(st.support(body) == set(range(n))
                    for n, body in program[1].values()), 'erasing compiler')
        return rb.analyze(program, depth, budget, mode == 'strict')
    except RecursionError:
        return None


def improve(b, checks, hint=None):
    """Discover or replay. Every hint must come from the enumerated recipes."""
    import eager49, round49, order_archive
    from verify_61 import encode, parse

    def wants(stage):
        return not hint or hint[0].split('/')[0] == stage

    def test(core, stage, depths, modes, cap, block=False):
        if hint and core != hint[1]:
            return
        t = blc.parse(core)
        progs = ({'block': round49.compile_blocks(t, False)}
                 if block else round49.programs(t))
        for d in depths:
            for c in progs if block else ('block', 'split', 'lift', 'hoist'):
                for mode in modes:
                    key = f'{stage}/{c}/{d}/{mode}'
                    if not hint or hint == (key, core):
                        if failed_return(progs[c], core, d, mode, cap):
                            return key, core, ''

    if wants('model'):
        for x in variants(b, 6, 256, True):
            if not hint or x == hint[1]:
                t = parse(x)
                for i, check in enumerate(checks, 1):
                    key = f'model/{i}'
                    if (not hint or (key, x) == hint) and check(t):
                        return key, x, ''
    if wants('optional'):
        if p := test(b, 'optional', [3, 2, 1, 4, 0], ['full'], 1600):
            return p
    if wants('relevant') and (q := eager49.prefix(b)):
        if p := test(encode(q[0]), 'relevant', [3, 2, 1, 4], ['strict', 'eager'], 1400):
            return p
    if wants('develop'):
        for x in variants(b, 4, 150):
            if x != b:
                modes = ['strict', 'eager'] if eager49.relevant(parse(x)) else ['full']
                if p := test(x, 'develop', [3], modes, 1550, True):
                    return p
    if wants('semantic'):
        for x in variants(b, 3, 180, source=False):
            if x != b and (not hint or x == hint[1]):
                if proof := order_archive.check(x, contexts=(0, 1), budget=2000):
                    return 'semantic', x, 'order' + str(proof[0])
    if wants('deep') and (q := eager49.prefix(b)):
        if p := test(encode(q[0]), 'deep', [3, 4, 5], ['strict', 'eager'], 5800, True):
            return p


def keys(b):
    # All keys are closed. Discharge only singleton residuals.
    return set(variants(b, 8, 300, True))


def bridges(terms, answers, add):
    """A single nonrecursive join against earlier proofs."""
    import archive_bounds
    previous = {r['input']: r['full_after'] for r in read(RESULTS / 'archive47/decisions.csv')}
    for n in (47, 48):
        for r in read(RESULTS / f'rankings/remaining{n}.csv'):
            if r['full'] != 'unknown':
                previous[r['input']] = r['full']
    previous.update({b: row[0] for b, row in answers.items()})
    index = {}
    for x, verdict in sorted(previous.items(), key=lambda p: (len(p[0]), p[0])):
        for k in keys(x):
            old = index.setdefault(k, x)
            require(verdict == previous[old], (old, x))
    for b in sorted(terms.keys() - answers.keys()):
        for k in sorted(keys(b)):
            if x := index.get(k):
                bound = ''
                if previous[x] == 'halt':
                    bound = archive_bounds.semantic(blc.parse(x))
                    if not bound:
                        continue
                else:
                    require(previous[x] == 'diverge', x)
                add(b, f'bridge/{x}', core=k, bound=bound)
                break


def extend(terms, answers, add, checks, discover):
    hints = {}
    if not discover:
        for r in read(RESULTS / 'runtime49/transfer.csv'):
            b, key = r['input'], r['evidence']
            if b not in answers and not key.startswith('bridge/'):
                require(b in terms and b not in hints, b)
                hints[b] = key, r['core']
    todo = sorted(terms.keys() - answers.keys()) if discover else sorted(hints)
    for i, b in enumerate(todo):
        proof = improve(b, checks, hints.get(b))
        if proof:
            key, core, bound = proof
            add(b, key, core=core, bound=bound)
        elif not discover:
            raise ValueError(f'no proof for {b}')
        if discover and i % 100 == 0:
            print(i, 'tested,', len(answers), 'decisions', file=sys.stderr, flush=True)
    bridges(terms, answers, add)

def compare(answers):
    """Reuse the original mode, depth and budget for each architecture."""
    import round49
    stats = Counter()
    for b, (_, _, key, core, _) in answers.items():
        if key.startswith(('relevant/block/', 'deep/block/')):
            stage, _, d, mode = key.split('/')
            cap = 1400 if stage == 'relevant' else 5800
            progs = round49.programs(blc.parse(core))
            hits = {c: p for c, program in progs.items()
                    if (p := failed_return(program, core, int(d), mode, cap))}
            require('block' in hits, b)
            stats[tuple(sorted(hits))] += 1
            if len(hits) == 1:
                print(b, hits, file=sys.stderr)
    print('compilers on first block wins', stats, file=sys.stderr)

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('church_growth', type=Path)
    parser.add_argument('--discover', action='store_true')
    parser.add_argument('--compare', action='store_true')
    args = parser.parse_args()
    root = args.church_growth.resolve()
    sys.path.append(str(root))
    sys.setrecursionlimit(5000)
    import round49
    terms, answers = roster(), {}

    def add(b, evidence, *, core='', bound='', head=''):
        full = 'halt' if bound else 'diverge'
        if bound:
            head = 'halt'
        require(b in terms and (not head or terms[b] in ('unknown', head)), b)
        if b in answers:
            old_full, old_h, *_ = answers[b]
            require(full == old_full and (not head or old_h in ('', head)), b)
            if old_h or not head:
                return
        answers[b] = full, head, evidence, core, bound

    checks = tables()
    with tempfile.TemporaryDirectory() as tmp, redirect_stdout(sys.stderr):
        exe = round49.build(ROOT, Path(tmp))
        original(root, terms, add, checks, exe)
    extend(terms, answers, add, checks, args.discover)
    if args.compare:
        compare(answers)
    output = csv.writer(sys.stdout, lineterminator='\n')
    output.writerow(FIELDS)
    for b, result in sorted(answers.items()):
        output.writerow((b, *result))
    print(Counter((a, h) for a, h, *_ in answers.values()), file=sys.stderr)


if __name__ == '__main__':
    main()
