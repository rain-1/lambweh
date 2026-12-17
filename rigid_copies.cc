// Infer one rigid context from sibling arguments and count disjoint copies.
// Note 57. All occurrences of X represent rigid variables, possibly distinct.
#include "rigid_machine.h"

// At the first match, can the selected child alone account for the entire
// head? Compare suspensions modulo the names of already rigid variables.
Id coverage(Machine& m, Pattern& p) {
    const auto& w = m.args;
    Id z = w[p.index];
    std::vector<Id> guards, needed, args;
    if (!p.matches(m, w[p.index-1], z, &guards)) return 0;
    for (Id a : guards) {
        if (!m.expose(a, args, true)) return 0;
        needed.insert(needed.end(), args.begin(), args.end());
    }
    for (Id i = 0; i < w.size(); ++i)
        if (i != p.index && i != p.index - 1) needed.push_back(w[i]);

    auto same = [&](auto& self, Id a, Id b, int& fuel) -> bool {
        if (a == b) return true;
        if (a <= F || b <= F || a >= B || b >= B || fuel <= 0) return false;
        --fuel;
        return self(self, m.nodes[a].u, m.nodes[b].u, fuel) &&
               self(self, m.nodes[a].v, m.nodes[b].v, fuel);
    };
    for (Id depth = 1; depth <= 4; ++depth) {
        m.expose(z, args, false);
        for (Id& a : needed) {
            for (Id b : args) {
                int fuel = 128;
                if (same(same, a, b, fuel)) { a = X; break; }
            }
        }
        if (std::all_of(needed.begin(), needed.end(), [](Id a) { return a == X; }))
            return depth;
        if (args.empty()) break;
        z = args.front();
    }
    return 0;
}

int main() try {
    Id limit;
    if (!(std::cin >> limit) || limit > 100000000) return 1;
    Machine m;
    Pattern p;
    Id x = m.add(F, F), hits = 0, first = 0, heads = 0, before_beta = 0, cover = 0;
    Id bypassed = 0;
    std::vector<Id> samples;
    while (heads < limit) {
        auto previous = m.steps;
        m.expose(x, m.args, false);
        if (m.steps > previous) before_beta = hits;
        auto& w = m.args;
        if (!p.arity && heads < 256) {
            for (Id i = 1; i < w.size(); ++i) {
                if (p.infer(m, w[i-1], w[i])) {
                    p.arity = w.size();
                    p.index = i;
                    first = heads;
                    auto saved = m.steps;
                    cover = coverage(m, p);
                    m.steps = saved;
                    break;
                }
            }
        }
        if (!p.arity && heads >= 256) return 0;
        ++heads;
        auto begin = w.begin();
        if (p.arity && w.size() == p.arity && p.matches(m, w[p.index-1], w[p.index])) {
            begin += p.index;
            // A different child is still a valid descent but earns no copies.
            if (m.active[*begin]) {
                ++hits;
            } else {
                ++bypassed;
                if (samples.size() < 16) samples.push_back(hits);
            }
        }
        auto it = std::find_if(begin, w.end(), [&](Id a) { return m.active[a]; });
        if (it == w.end()) break;
        x = *it;
        if (m.nodes.size() > 4000000) m.collect(x);
    }
    if (!hits) return 0;
    std::cout << heads << ' ' << m.steps << ' ' << first << ' ' << p.arity
              << ' ' << p.arity - p.index << ' ' << hits << ' ' << before_beta
              << ' ' << cover << ' ' << bypassed;
    for (Id h : samples) std::cout << ' ' << h;
    std::cout << '\n';
    for (Id i = 4; i < p.code.size(); ++i) {
        auto [u, v] = p.code[i];
        if (v == H || v == B) std::cout << (v == H ? 'H' : 'B') << ' ' << u;
        else std::cout << "@ " << u << ' ' << v;
        std::cout << '\n';
    }
} catch (Limit&) {
    return 0;
}
