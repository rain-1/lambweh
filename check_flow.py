"""Check local closure conditions without relying on the flow worklist."""


def validate(code, k, active, values, transfers, pump=None):
    root = (0, (), ())
    if root not in active or values.get(root):
        raise ValueError("missing root or possible WHNF")

    def include(src, dst):
        if src not in active or not values.get(src, set()) <= values.get(dst, set()):
            raise ValueError("unproved flow inclusion")

    for site in active:
        i, env, ctx = site
        if pump and i in pump:
            include((pump[i], env, ctx), site)
        node = code[i]
        if isinstance(node, int):
            if not values.get(env[node], set()) <= values.get(site, set()):
                raise ValueError("missing variable value")
        elif len(node) == 1:
            if (i, env) not in values.get(site, set()):
                raise ValueError("missing lambda")
        else:
            fn = (node[0], env, ctx)
            if fn not in active:
                raise ValueError("missing function")
            for lam, captured in values.get(fn, set()):
                (body,) = code[lam]
                call_context = ((i,) + ctx)[:k]
                address = transfers[site, (lam, captured)]
                include((node[1], env, ctx), address)
                include((body, (address,) + captured, call_context), site)
