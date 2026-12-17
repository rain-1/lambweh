// Note 56. Input is the pure tree state produced by turn_trees.Machine.enter.
// Positions in the arena represent immutable trees. Zero is a wildcard.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <vector>

using Id = std::uint32_t;
using Pair = std::pair<Id, Id>;
constexpr Id hole = 0, A = 1, D = UINT32_MAX, E = D - 1;
struct Inconclusive {};

// The second slot is a tag for unary nodes, otherwise the right child.
struct Tree { Id u, v; };
struct Machine {
    bool left;
    std::vector<Tree> nodes{{}, {}};
    std::vector<Id> pending;
    Id copies = 0;

    Id make(Id u, Id v) {
        if (nodes.size() >= E) throw Inconclusive{};
        nodes.push_back({u, v});
        return nodes.size() - 1;
    }

    Pair run(Pair input, Id steps, std::string *trace = nullptr) {
        auto [x, y] = input;
        for (Id i = 0; i < steps; ++i) {
            if (x == hole) throw Inconclusive{};
            const auto [u, v] = nodes[x];
            if (trace) trace->push_back(x == A ? 'A' : v == D ? 'D' : v == E ? 'E' : 'S');
            if (x == A) {
                ++copies;
                Id d = make(y, D);
                Id j = make(d, make(d, E));
                y = make(left ? y : d, j);
            } else if (v == D) {
                y = make(u, y);
            } else if (v == E) {
                y = make(u, make(y, D));
            } else {
                pending.push_back(u);
                x = y;
                y = v;
                continue;
            }
            if (pending.empty()) throw Inconclusive{};
            x = pending.back();
            pending.pop_back();
        }
        return {x, y};
    }

    // Common skeleton. Reuse a exactly when it already covers b.
    std::unordered_map<std::uint64_t, Id> memo;
    Id meet(Id a, Id b, int depth = 0) {
        if (a == b) return a;
        if (a <= A || b <= A) return hole;
        if (depth > 4096) throw Inconclusive{};
        auto key = (std::uint64_t(a) << 32) | b;
        auto it = memo.find(key);
        if (it != memo.end()) return it->second;
        Tree s = nodes[a], t = nodes[b];
        if ((s.v >= E || t.v >= E) && s.v != t.v) return hole;
        Id u = meet(s.u, t.u, depth + 1);
        Id v = s.v >= E ? s.v : meet(s.v, t.v, depth + 1);
        return memo[key] = (u == s.u && v == s.v) ? a : make(u, v);
    }

    void count(Id a, std::unordered_set<Id>& used) const {
        if (a == hole || !used.insert(a).second || a == A) return;
        auto [u, v] = nodes[a];
        count(u, used);
        if (v < E) count(v, used);
    }

    void check(Pair initial, Id start, Id period) {
        Pair cut = run(initial, start);
        pending.clear();
        auto [x, y] = run(cut, period);
        Pair pattern{meet(cut.first, x), meet(cut.second, y)};

        // An arbitrary untouched stack may be present below this one.
        pending.clear();
        copies = 0;
        auto [a, b] = run(pattern, period);
        if (meet(pattern.first, a) != pattern.first ||
            meet(pattern.second, b) != pattern.second) throw Inconclusive{};
        std::unordered_set<Id> used;
        count(pattern.first, used);
        count(pattern.second, used);
        std::cout << pending.size() << ' ' << copies << ' ' << used.size() << '\n';
    }
};

// Only proposes parameters. No conclusion follows from a repeated trace.
Pair candidate(const std::string& s) {
    constexpr Id k = 1024;
    Id n = s.size();
    if (n <= k) throw Inconclusive{};
    auto tail = s.substr(n - k);
    std::size_t i = n - k;
    while (i && (i = s.rfind(tail, i - 1)) != std::string::npos) {
        Id p = n - k - i;
        if (2 * p > n) break;
        if (s.compare(n - p, p, s, n - 2 * p, p)) continue;
        Id start = n - 2 * p;
        while (start && s[start - 1] == s[start - 1 + p]) --start;
        // Rotate to a low point to avoid popping an old frame.
        int h = 0, low = 0;
        Id shift = 0;
        for (Id j = 0; j < p; ++j) {
            h += s[start + j] == 'S' ? 1 : -1;
            if (h < low) { low = h; shift = j + 1; }
        }
        return {start + shift, p};
    }
    throw Inconclusive{};
}

int main() try {
    Machine m;
    std::cin.exceptions(std::ios::failbit);
    Id start, period, n;
    std::cin >> start >> period >> m.left >> n;
    if (start > 200000000 || period > 50000000) throw Inconclusive{};
    while (n--) {
        char tag;
        Id u, v;
        std::cin >> tag >> u >> v;
        if (!u || u >= m.nodes.size() || (tag == 'S' && (!v || v >= m.nodes.size())))
            throw Inconclusive{};
        if (tag != 'D' && tag != 'E' && tag != 'S') throw Inconclusive{};
        m.make(u, tag == 'D' ? D : tag == 'E' ? E : v);
    }
    Pair seed;
    std::cin >> seed.first >> seed.second >> n;
    m.pending.resize(n);
    for (Id& a : m.pending) std::cin >> a;
    for (Id a : {seed.first, seed.second})
        if (!a || a >= m.nodes.size()) throw Inconclusive{};
    for (Id a : m.pending) if (!a || a >= m.nodes.size()) throw Inconclusive{};
    m.nodes.reserve(start + 2 * period);
    if (period) {
        m.check(seed, start, period);
    } else {
        std::string s;
        s.reserve(start);
        m.run(seed, start, &s);
        auto [a, p] = candidate(s);
        std::cout << a << ' ' << p << '\n';
    }
} catch (Inconclusive&) {
    // No proof.
    return 0;
}
