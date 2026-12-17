// Factor an obligation by removing rigid prefixes after linear reduction.
// The result is an independent open term. See note 59.
#include "rigid_machine.h"

struct Split {
    Machine m;
    std::vector<Id> first, second;
    std::map<Id, Id> cache;
    Id fuel = 1000000, cuts[2]{};

    // Stop at F. Rewriting only fully supplied H and B never duplicates.
    Id weak(Id x, Id depth = 0) {
        if (depth > 1024 || !fuel--) throw Limit{};
        if (x <= Y || m.nodes[x].v >= B) return x;
        auto [u, v] = m.nodes[x];
        Id f = weak(u, depth + 1);
        if (f > Y) {
            auto [a, b] = m.nodes[f];
            if (b == H) return weak(m.add(a, m.add(v, B)), depth + 1);
            if (b < B && a > Y && m.nodes[a].v == B)
                return weak(m.add(m.nodes[a].u, m.add(b, v)), depth + 1);
        }
        return f == u ? x : m.add(f, v);
    }

    Id strip(Id x, Id depth = 0) {
        if (x <= Y || x >= B) return x;
        if (depth > 1024) throw Limit{};
        if (auto it = cache.find(x); it != cache.end()) return it->second;
        Id p = weak(x);
        std::vector<Id> args;
        Id t = p;
        while (t > Y && m.nodes[t].v < B) {
            args.push_back(m.nodes[t].v);
            t = m.nodes[t].u;
        }
        // Each list uses stack order. Equality is structural because the
        // entire run uses pair interning, even inside the inherited terms.
        if (t == X && args == first) {
            ++cuts[0];
            return cache[x] = K;
        }
        if (t == X && !second.empty() && args == second) {
            ++cuts[1];
            return cache[x] = Y;
        }
        if (p <= Y) return cache[x] = p;
        auto [a, b] = m.nodes[p];
        Id left = strip(a, depth + 1), right = strip(b, depth + 1);
        return cache[x] = m.add(left, right);
    }

    // Optional extra check. Can the immediately preceding sibling alone
    // account for all removed arguments? Zero leaves the full list intact.
    Id cover() {
        if (second.empty()) return 0;
        Id z = second.front();
        auto needs = first;
        needs.insert(needs.end(), second.begin() + 1, second.end());
        std::vector<Id> args;
        for (Id i = 1; i <= 32; ++i) {
            m.expose(z, args, false);
            for (Id& a : needs)
                if (std::find(args.begin(), args.end(), a) != args.end()) a = X;
            if (std::all_of(needs.begin(), needs.end(), [](Id a) { return a == X; }))
                return i;
            if (args.empty()) break;
            z = args.front();
        }
        return 0;
    }

    void run(Id child) {
        m.share(22);
        Id x = m.add(F, F);
        for (Id i = 0; i <= 81; ++i) {
            m.expose(x, m.args, false);
            if (m.args.empty()) throw Limit{};
            if (i == 0) first.assign(m.args.begin() + 1, m.args.end());
            x = m.args.front();
        }
        auto& w = m.args;
        if (w.size() != 8 || child < 1 || child > 7) throw Limit{};
        Id index = w.size() - child;
        second.assign(w.begin() + index + 1, w.end());
        Id coverage = cover();
        Id root = strip(w[index]);
        if (!cuts[0] || (child > 1 && !cuts[1])) throw Limit{};

        std::map<Id, Id> names;
        std::vector<Node> code;
        auto emit = [&](auto& self, Id a) -> Id {
            if (a <= Y || a >= B) return a;
            if (names.count(a)) return names.at(a);
            auto [u, v] = m.nodes[a];
            Id left = self(self, u), right = self(self, v);
            code.push_back({left, right});
            return names[a] = Y + code.size();
        };
        Id end = emit(emit, root);
        std::cout << first.size() << ' ' << second.size() << ' ' << coverage
                  << ' ' << cuts[0] << ' ' << cuts[1] << ' ' << end << '\n';
        for (auto [a, b] : code) std::cout << a << ' ' << b << '\n';
    }
};

int main() try {
    Id child;
    if (!(std::cin >> child)) return 1;
    Split{}.run(child);
} catch (Limit&) {
    return 0;
}
