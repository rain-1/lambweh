// A normalization proof with a previously proved context as a subroutine.
// See note 58 for the two substitutions and the meaning of the weights.
#include "rigid_machine.h"

struct Template {
    Machine& m;
    Id app(Id x, Id y) { return m.add(x, y); }
    Id box(Id x) { return app(x, B); }
    Id delay(Id x) { return app(x, H); }
    Id twice(Id x) { return box(box(x)); }
    Id j(Id x) { return app(x, delay(x)); }
    Id two(Id x) { return app(app(x, X), X); }
    Id r = box(delay(delay(F)));

    Id inner(Id w) {
        Id p = twice(app(j(r), w)), q = twice(app(delay(r), w));
        Id u = app(app(j(q), two(j(p))), X);
        return app(u, two(j(twice(app(box(w), u)))));
    }
    Id outer(Id k, Id y) {
        Id g = app(delay(box(j(delay(F)))), box(k));
        Id w = app(twice(k), app(app(delay(r), g), y));
        return app(app(j(twice(app(box(g), y))), inner(w)), X);
    }
};

struct Proof {
    Id goals = 0, calls = 0, gain = 0;
};

// DFS over all obligations. An edge through the selected sibling earns
// one credit. Any single path to a Y head proves a lower bound. Sharing
// can cause a better path to be missed, which is harmless here.
Proof prove(Pattern& inner, unsigned power) {
    Machine m;
    m.share(power);
    Id root = Template{m}.outer(K, Y);
    std::vector<unsigned char> state(m.bound);
    struct Visit { Id term, credits; };
    std::vector<Visit> todo{{root, 0}};
    std::vector<Id> guards;
    Proof out;
    while (!todo.empty()) {
        auto [x, credit] = todo.back();
        todo.pop_back();
        if (credit == H) { state[x] = 2; continue; }
        if (state[x] == 2) continue;
        if (state[x] == 1) throw Limit{};
        state[x] = 1;
        todo.push_back({x, H});
        ++out.goals;
        auto& w = m.args;
        m.expose(x, w, false);
        if (m.head == Y) out.gain = std::max(out.gain, credit);
        guards.clear();
        bool use = w.size() == 3 && inner.matches(m, w[1], w[2], &guards);
        if (use) {
            // Rigidity alone says nothing about full normalization.
            for (Id g : guards) if (m.active[g]) throw Limit{};
            ++out.calls;
        }
        for (Id i = w.size(); i-- > 0; ) {
            if ((use && i == 1) || !m.active[w[i]]) continue;
            todo.push_back({w[i], credit + (use && i == 2)});
        }
    }
    return out;
}

bool equal(const Machine& m, Id a, Id b, int& fuel) {
    if (a == b) return true;
    if (a <= F || b <= F || a >= B || b >= B || --fuel < 0) return false;
    auto l = m.nodes[a], r = m.nodes[b];
    return equal(m, l.u, r.u, fuel) && equal(m, l.v, r.v, fuel);
}

// Match the unreduced spelling of the outer template. Its two pieces
// (B S T) U and H(D(H R G)) S T U reduce to S (T U) and
// (H R G) (S (T U)). The selected sibling must be T U.
struct Source {
    static constexpr Id S = 3, T = 4, U = 5;
    Machine syntax;
    Id root;
    std::vector<Id> binding;

    Source() {
        syntax.nodes.resize(6);
        syntax.active.resize(6);
        Template t{syntax};
        Id g = t.app(t.delay(t.box(t.j(t.delay(F)))), t.box(K));
        Id y = t.app(t.app(t.box(S), T), U);
        Id q = t.twice(t.app(t.delay(t.r), g));
        Id v = t.app(t.app(t.app(t.delay(q), S), T), U);
        root = t.app(t.app(t.j(t.twice(t.app(t.box(g), y))),
                           t.inner(t.app(t.twice(K), v))), X);
        binding.resize(syntax.nodes.size());
    }

    bool matches(Machine& m, Id x, Id z, std::vector<Id>* needs) {
        std::fill(binding.begin(), binding.end(), H);
        auto bind = [&](Id p, Id a) {
            if (p < K || p >= B) return p == a;
            if (a >= B) return false;
            if (binding[p] == H) {
                binding[p] = a;
                return true;
            }
            int cap = 64;
            return equal(m, binding[p], a, cap);
        };
        binding[root] = x;
        for (Id i = root; i > U; --i) {
            Id a = binding[i];
            if (a <= F || a >= B) return false;
            auto r = m.nodes[a], l = syntax.nodes[i];
            if (!bind(l.u, r.u) || !bind(l.v, r.v)) return false;
        }
        if (z <= F || !bind(T, m.nodes[z].u) || !bind(U, m.nodes[z].v)) return false;
        for (Id a : {binding[K], binding[S]}) {
            if (needs) {
                std::vector<Id> args;
                if (!m.expose(a, args, true)) return false;
                needs->insert(needs->end(), args.begin(), args.end());
            } else if (!m.rigid(a)) return false;
        }
        return true;
    }
};

Id coverage(Machine& m, Id z, std::vector<Id> needs) {
    std::vector<Id> args;
    for (Id depth = 1; depth <= 16; ++depth) {
        m.expose(z, args, false);
        for (Id& a : needs) {
            for (Id b : args) {
                int cap = 128;
                if (equal(m, a, b, cap)) { a = X; break; }
            }
        }
        if (std::all_of(needs.begin(), needs.end(), [](Id a) { return a == X; }))
            return depth;
        if (args.empty()) break;
        z = args.front();
    }
    return 0;
}

int main() try {
    Id limit, power;
    if (!(std::cin >> limit >> power) || !limit || limit > 2000000000) return 1;
    Machine m;
    Pattern inner;
    Source outer;
    Id x = m.add(F, F), first = 0, cover = 0, hits = 0, paid = 0, trials = 0;
    auto& w = m.args;
    for (Id i = 0; i < 256; ++i) {
        m.expose(x, w, false);
        if (w.empty()) return 0;
        if (w.size() == 8 && inner.infer(m, w[1], w[2])) {
            first = i;
            break;
        }
        x = w.front();
    }
    if (!first) return 0;
    Id heads = 0;
    while (heads < limit) {
        ++heads;
        Id pos = 0;
        if (w.size() == 8) {
            ++trials;
            std::vector<Id> needs;
            bool ok = outer.matches(m, w[2], w[3], heads == 1 ? &needs : nullptr);
            if (heads == 1) {
                if (!ok || !(cover = coverage(m, w[3], needs))) return 0;
            }
            pos = 3;
            if (ok && m.active[w[pos]]) ++hits;
        }
        while (pos < w.size() && !m.active[w[pos]]) ++pos;
        if (pos == w.size()) break;
        x = w[pos];
        if (m.nodes.size() > 4000000) m.collect(x);
        auto cost = m.steps;
        m.expose(x, w, false);
        if (m.steps > cost) paid = hits;
    }
    auto a = prove(inner, power);
    std::cout << first << ' ' << cover << ' ' << a.goals << ' ' << a.calls
              << ' ' << a.gain << ' ' << heads << ' ' << trials << ' '
              << hits << ' ' << paid << '\n';
    for (Id i = 4; i < inner.code.size(); ++i)
        std::cout << inner.code[i].u << ' ' << inner.code[i].v << '\n';
} catch (Limit&) {
    return 0;
}
