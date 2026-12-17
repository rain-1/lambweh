#pragma once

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

constexpr Id K = 2, Y = 3;

struct Machine {
    std::vector<Node> nodes{{}, {}};
    std::vector<char> active{0, 1};  // syntactically contains F
    std::vector<Id> args, scratch;
    std::uint64_t steps = 0;

    // For complete proofs of a template, keep K and Y as distinct atoms.
    // The table interns ordered pairs by exact equality, including tags.
    std::vector<Id> table;
    Id head = X, bound = 16000000;

    void share(unsigned power) {
        if (power < 4 || power > 27 || nodes.size() != 2) throw Limit{};
        table.resize(1u << power);
        bound = table.size() * 3 / 4;
        nodes.reserve(bound);
        active.reserve(bound);
        nodes.resize(4);
        active.resize(4);
    }

    Id add(Id a, Id b) {
        if (nodes.size() >= bound) throw Limit{};
        if (!table.empty()) {
            std::uint64_t h = (std::uint64_t(a) << 32) | b;
            h ^= h >> 29;
            h *= 0xbf58476d1ce4e5b9ULL;
            h ^= h >> 30;
            h *= 0x94d049bb133111ebULL;
            h ^= h >> 31;
            Id mask = table.size() - 1, i = h & mask;
            for (; table[i]; i = (i + 1) & mask) {
                auto n = nodes[table[i]];
                if (n.u == a && n.v == b) return table[i];
            }
            table[i] = nodes.size();
        }
        nodes.push_back({a, b});
        active.push_back(active[a] || (b < B && active[b]));
        return nodes.size() - 1;
    }

    // A nonempty observation vector protects the initial portion of the
    // arena during a symbolic trace. Record only inspected constructors.
    std::vector<char> inspected;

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
            if (!table.empty() && (x == K || x == Y)) break;
            if (!fuel--) {
                if (probe) return false;
                throw Limit{};
            }
            if (x < inspected.size()) inspected[x] = 1;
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
        head = x;
        return true;
    }

    bool rigid(Id a) {
        auto n = nodes.size(), cost = steps;
        bool ok = expose(a, scratch, true);
        if (table.empty()) {
            nodes.resize(n);
            active.resize(n);
        }
        steps = cost;
        return ok;
    }

    // At a branch boundary the next argument is the only live root.
    void collect(Id& root) {
        if (!table.empty()) throw Limit{};
        Id base = std::max<std::size_t>(2, inspected.size());
        std::vector<Node> live;
        std::vector<char> flags;
        auto copy = [&](Id a) -> Id {
            if (a < base || a >= B) return a;
            auto& old = nodes[a];
            if (old.v != moved) {
                live.push_back(old);
                flags.push_back(active[a]);
                old = {Id(base + live.size() - 1), moved};
            }
            return old.u;
        };
        root = copy(root);
        for (Id i = 0; i < live.size(); ++i) {
            auto [u, v] = live[i];
            Id a = copy(u), b = copy(v);
            live[i] = {a, b};
        }
        nodes.resize(base);
        active.resize(base);
        nodes.insert(nodes.end(), live.begin(), live.end());
        active.insert(active.end(), flags.begin(), flags.end());
    }
};

// Pattern nodes 0..3 stand for X, F, a rigid expression K and a rigid
// application Y = L z carrying the selected sibling z. Local node numbers
// describe sharing of actual suspensions, never equality of variable names.
struct Pattern {
    std::vector<Node> code;
    std::vector<Id> binding;
    Id arity = 0, index = 0;

    bool infer(Machine& m, Id v, Id z) {
        if (!m.table.empty() || v <= F || z <= F || !m.active[z]) return false;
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
                    if (a <= F || (!m.table.empty() && a <= Y) || m.nodes[a].v != z) return false;
                    a = m.nodes[a].u;
                }
                if (!m.rigid(a)) return false;
                if (guards) guards->push_back(a);
                return true;
            }
            if (a <= F || (!m.table.empty() && a <= Y)) return false;
            if (binding[p] && binding[p] != a) return false;
            binding[p] = a;
            return true;
        };
        for (Id i = code.size() - 1; i >= 4; --i) {
            Id a = binding[i];
            if (a <= F || (!m.table.empty() && a <= Y)) return false;
            auto [u, w] = m.nodes[a];
            if (!bind(code[i].u, u) || !bind(code[i].v, w)) return false;
        }
        return true;
    }
};
