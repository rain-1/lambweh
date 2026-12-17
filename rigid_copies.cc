// Infer one rigid context from sibling arguments and count disjoint copies.
// Note 57. All occurrences of X represent rigid variables, possibly distinct.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <map>
#include <stdexcept>
#include <vector>

using Id = std::uint32_t;
constexpr Id X = 0, F = 1, H = UINT32_MAX, B = H - 1, moved = B - 1;
struct Node { Id u, v; };  // H(u), B(u), or application u v
struct Limit {};

struct Machine {
    std::vector<Node> nodes{{}, {}};
    std::vector<char> active{0, 1};  // syntactically contains F
    std::vector<Id> args, scratch;
    std::uint64_t steps = 0;

    Id add(Id a, Id b) {
        if (nodes.size() >= 16000000) throw Limit{};
        nodes.push_back({a, b});
        active.push_back(active[a] || (b < B && active[b]));
        return nodes.size() - 1;
    }

    // F x = x (x (H x)), H x y = x (B y), B y z w = y (z w).
    // Stack order is last source argument first. For a rigidity test stop
    // immediately if crossing an unapplied lambda would be necessary.
    bool expose(Id x, std::vector<Id>& stack, bool probe) {
        stack.clear();
        auto get = [&]() -> Id {
            if (stack.empty()) return X;
            ++steps;
            Id a = stack.back();
            stack.pop_back();
            return a;
        };
        for (Id fuel = probe ? 128 : 4000000; x != X; ) {
            if (!fuel--) {
                if (probe) return false;
                throw Limit{};
            }
            if (x == F) {
                if (probe && stack.empty()) return false;
                x = get();
                stack.push_back(add(x, add(x, H)));
            } else {
                auto [u, v] = nodes[x];
                if (v == H) {
                    if (probe && stack.empty()) return false;
                    stack.push_back(add(get(), B));
                } else if (v == B) {
                    if (probe && stack.size() < 2) return false;
                    Id a = get(), b = get();
                    stack.push_back(add(a, b));
                } else {
                    stack.push_back(v);
                }
                x = u;
            }
        }
        return true;
    }

    bool rigid(Id a) {
        auto n = nodes.size(), cost = steps;
        bool ok = expose(a, scratch, true);
        nodes.resize(n);
        active.resize(n);
        steps = cost;
        return ok;
    }

    // At a branch boundary the next argument is the only live root.
    void collect(Id& root) {
        std::vector<Node> live(2);
        std::vector<char> flags{0, 1};
        auto copy = [&](Id a) -> Id {
            if (a <= F || a >= B) return a;
            auto& old = nodes[a];
            if (old.v != moved) {
                live.push_back(old);
                flags.push_back(active[a]);
                old = {Id(live.size() - 1), moved};
            }
            return old.u;
        };
        root = copy(root);
        for (Id i = 2; i < live.size(); ++i) {
            auto [u, v] = live[i];
            Id a = copy(u), b = copy(v);
            live[i] = {a, b};
        }
        nodes.swap(live);
        active.swap(flags);
    }
};

// Pattern nodes 0..3 stand for X, F, a rigid expression K and a rigid
// application Y = L z carrying the selected sibling z. Local node numbers
// describe sharing of actual suspensions, never equality of variable names.
constexpr Id K = 2, Y = 3;
struct Pattern {
    std::vector<Node> code;
    std::vector<Id> binding;
    Id arity = 0, index = 0;

    bool infer(Machine& m, Id v, Id z) {
        if (v <= F || z <= F || !m.active[z]) return false;
        code.resize(4);
        std::map<Id, Id> seen;
        bool found = false, fixed = false;
        auto visit = [&](auto& self, Id a) -> Id {
            if (a <= F || a >= B) return a;
            if (seen.count(a)) return seen.at(a);
            if (seen.size() == 64) throw Limit{};
            seen[a] = 0;
            auto [u, w] = m.nodes[a];
            if (w == z && m.rigid(u)) {
                found = true;
                return seen[a] = Y;
            }
            if (m.rigid(a)) { fixed = true; return seen[a] = K; }
            Id p = self(self, u), q = self(self, w);
            code.push_back({p, q});
            return seen[a] = code.size() - 1;
        };
        try {
            Id root = visit(visit, v);
            return found && fixed && root >= 4 && root + 1 == code.size();
        } catch (Limit&) {
            return false;
        }
    }

    bool matches(Machine& m, Id v, Id z, std::vector<Id>* guards = nullptr) {
        binding.assign(code.size(), 0);
        binding.back() = v;
        auto bind = [&](Id p, Id a) {
            if (p < K || p >= B) return a == p;
            if (a >= B) return false;
            if (p == K || p == Y) {
                if (p == Y) {
                    if (a <= F || m.nodes[a].v != z) return false;
                    a = m.nodes[a].u;
                }
                if (!m.rigid(a)) return false;
                if (guards) guards->push_back(a);
                return true;
            }
            if (a <= F) return false;
            if (binding[p] && binding[p] != a) return false;
            binding[p] = a;
            return true;
        };
        for (Id i = code.size() - 1; i >= 4; --i) {
            Id a = binding[i];
            if (a <= F) return false;
            auto [u, w] = m.nodes[a];
            if (!bind(code[i].u, u) || !bind(code[i].v, w)) return false;
        }
        return true;
    }
};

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
