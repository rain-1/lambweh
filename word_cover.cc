// Conditional full normalization by composition words. See note 63.
#include "rigid_machine.h"
#include <set>
#include <string>
#include <utility>

using Goals = std::set<Id>;
using std::vector;

struct Words {
    // Lists of F, X and contexts [u] B^k. The empty u means just B^k.
    // Zero is also the empty list. No empty word is used as an operand.
    // In uniform mode K is any normalizing term, Y any endomorphism
    // of normalizing terms. Neither may be discarded by the linear rule.
    static constexpr Id f = 1, x = 2, opaque = 3, endo = 4, context = UINT32_MAX;
    vector<Node> cells{{}, {}, {}, {}, {}};
    vector<Id> table, cut{0, 0, 0, 0, 0};  // pointer to X suffix, or context tag
    vector<char> active{0, 1, 0, 1, 1}, status{0, 0, 0, 0, 0};
    vector<Id> emitted;
    Id mask, rigid, fun, blue, arbitrary, safe;
    bool uniform;
    std::uint64_t fuel = 5000000000ull;

    explicit Words(unsigned power, bool general = false)
        : table(1u << power), mask(table.size() - 1), uniform(general) {
        Id cap = mask / 4 * 3;
        cells.reserve(cap);
        cut.reserve(cap);
        active.reserve(cap);
        status.reserve(cap);
        rigid = cons(x, 0);
        fun = cons(f, 0);
        blue = cons(intern(0, 1, true), 0);
        arbitrary = cons(opaque, 0);
        safe = cons(endo, 0);
    }

    Id intern(Id a, Id b, bool op) {
        std::uint64_t h = (std::uint64_t(a) << 32) ^ (std::uint64_t(b) << 1) ^ op;
        h ^= h >> 29;
        h *= 0xbf58476d1ce4e5b9ULL;
        h ^= h >> 31;
        h *= 0x94d049bb133111ebULL;
        h ^= h >> 28;
        Id i = h & mask;
        while (table[i]) {
            Id n = table[i];
            if (cells[n].u == a && cells[n].v == b && (cut[n] == context) == op)
                return n;
            i = (i + 1) & mask;
        }
        if (cells.size() >= mask / 4 * 3) throw Limit{};
        Id n = table[i] = cells.size();
        cells.push_back({a, b});
        active.push_back(active[a] || (!op && active[b]));
        cut.push_back(op ? context : a == x ? n : cut[b]);
        status.push_back(0);
        return n;
    }

    void charge(Id depth) {
        if (!fuel || depth > 30000) throw Limit{};
        --fuel;
    }

    void require_word(Id w) {
        if (active[w]) emitted.push_back(w);
    }

    Id prefix(Id w, Id end, Id depth) {
        if (w == end) return 0;
        charge(depth);
        auto [a, b] = cells[w];
        // Already canonical. Shortening the list creates no new adjacency.
        return intern(a, prefix(b, end, depth + 1), false);
    }

    Id cons(Id a, Id b, Id depth = 0) {
        if (a == x && cut[b]) {
            require_word(prefix(b, cut[b], depth));
            return cut[b];
        }
        if (uniform && a == x && b) {
            // X E = X for normalization if E maps SN to SN. A bare
            // B power does so, as does [U X] B^k provided U normalizes.
            auto [head, tail] = cells[b];
            if (head == endo) return cons(x, tail, depth + 1);
            if (head > endo) {
                Id u = cells[head].u;
                if (!u || (cut[u] && !cells[cut[u]].v)) {
                    require_word(prefix(u, cut[u], depth));
                    return cons(x, tail, depth + 1);
                }
            }
        }
        if (a > endo && cells[b].u > endo) {
            auto [u, k] = cells[a];
            auto [v, l] = cells[cells[b].u];
            if (k > UINT32_MAX - l) throw Limit{};
            Id r = concat(u, wrap(v, k), depth + 1);
            return intern(intern(r, k + l, true), cells[b].v, false);
        }
        return intern(a, b, false);
    }

    Id concat(Id u, Id v, Id depth = 0) {
        if (!u || !v) return u ? u : v;
        charge(depth);
        auto [a, b] = cells[u];
        return cons(a, concat(b, v, depth + 1), depth + 1);
    }

    Id wrap(Id u, Id k = 1) {
        if (!u) return 0;
        while (k--) {
            charge(0);
            u = cons(intern(u, 0, true), 0);
        }
        return u;
    }

    Id act(Id w, Id y, Id depth = 0) {
        if (!w) return y;
        charge(depth);
        auto [a, b] = cells[w];
        y = act(b, y, depth + 1);
        if (a == f) return act(y, act(y, concat(y, blue, depth + 1), depth + 1), depth + 1);
        if (a == x) {
            require_word(y);
            return rigid;
        }
        if (a == opaque) {
            // A normalizing operator can take an inert operand. Prove
            // inertness by consuming arbitrary normalizing arguments until
            // a rigid head remains. Keep every emitted requirement.
            for (Id i = 0; y != rigid; ++i) {
                if (y == arbitrary || i == 256 || depth > 400) throw Limit{};
                y = act(y, arbitrary, depth + 1);
            }
            return arbitrary;
        }
        if (a == endo) {
            require_word(y);
            return arbitrary;
        }
        auto [u, k] = cells[a];
        return concat(u, wrap(y, k), depth + 1);
    }

    Id compile(Id a, Id b) {
        if (b == H) return concat(a, blue);
        if (b == B) return wrap(a);
        return act(a, b);
    }

    void expand(Id w, bool append = false) {
        if (!append) emitted.clear();
        Id y = act(w, rigid);
        if (cut[y]) {
            require_word(prefix(y, cut[y], 0));
            require_word(cells[cut[y]].v);
        } else require_word(y);
    }

    // A finite proof must finish every child. A back edge gives no verdict.
    // A successful proof is reusable only under the same assumptions.
    Id finished = 0;
    bool prove(Id root, Id budget) {
        vector<Node> stack;
        emitted = {root};
        while (!stack.empty() || !emitted.empty()) {
            if (!stack.empty() && stack.back().u == emitted.size()) {
                status[stack.back().v] = 2;
                ++finished;
                stack.pop_back();
                continue;
            }
            Id a = emitted.back();
            emitted.pop_back();
            if (!active[a] || a == arbitrary || a == safe || status[a] == 2) continue;
            if (!budget || status[a] == 1) {
                for (Node frame : stack) status[frame.v] = 0;
                return false;
            }
            --budget;
            stack.push_back({Id(emitted.size()), a});
            status[a] = 1;
            // Leave the other pending branches on the stack.
            expand(a, true);
        }
        return true;
    }
};

// Each shared definition has its own local obligations. Include only those
// reachable from the selected root, even when it is an interior node.
struct Graph {
    vector<Node> code = vector<Node>(4);
    vector<Id> values;
    vector<vector<Id>> local = vector<vector<Id>>(4);

    explicit Graph(Words& w) : values{w.rigid, w.fun, w.uniform ? w.arbitrary : w.rigid,
                                    w.uniform ? w.safe : w.rigid} {}

    void read(Words& w) {
        Id n;
        if (!(std::cin >> n) || n > 1000000) throw Limit{};
        for (Id i = 4; i < n + 4; ++i) {
            Id a, b;
            if (!(std::cin >> a >> b) || a >= i || (b < B && b >= i)) throw Limit{};
            code.push_back({a, b});
            w.emitted.clear();
            values.push_back(w.compile(values[a], b >= B ? b : values[b]));
            local.push_back(w.emitted);
        }
    }

    vector<char> reachable(Id root) const {
        if (root >= values.size()) throw Limit{};
        vector<char> used(root + 1);
        used[root] = 1;
        for (Id i = root; i >= 4; --i) if (used[i]) {
            auto [a, b] = code[i];
            used[a] = 1;
            if (b < B) used[b] = 1;
        }
        return used;
    }

    Goals goals(Id root) const {
        auto used = reachable(root);
        Goals g{values[root]};
        for (Id i = 4; i <= root; ++i) if (used[i])
            g.insert(local[i].begin(), local[i].end());
        return g;
    }

    Id root() const { return values.size() - 1; }
};

// Assume all goals in have normalize. Try direct membership followed by
// one expansion of a source. Each hit is a necessary subproblem.
bool cover(Words& w, const Goals& have, Goals need) {
    for (Id a : have) need.erase(a);
    for (auto it = need.begin(); it != need.end(); ) {
        if (!w.active[*it]) it = need.erase(it);
        else ++it;
    }
    auto missing = need.size();
    unsigned hits = 0;
    for (auto it = have.rbegin(); it != have.rend() && !need.empty(); ++it) {
        w.expand(*it);
        auto before = need.size();
        for (Id a : w.emitted) need.erase(a);
        hits += before != need.size();
    }
    std::cout << have.size() << ' ' << missing << ' ' << hits << ' ' << need.size() << '\n';
    return need.empty();
}

bool first_head() {
    Machine m;
    m.share(22);
    m.expose(m.add(F, F), m.args, false);
    if (m.args.size() != 15) return false;
    Words w(26);
    vector<Id> memo(m.nodes.size());
    memo[X] = w.rigid;
    memo[F] = w.fun;
    auto visit = [&](auto&& self, Id v, Id d) -> Id {
        if (memo[v]) return memo[v];
        if (d > 4096) throw Limit{};
        auto [a, b] = m.nodes[v];
        Id u = self(self, a, d + 1);
        return memo[v] = w.compile(u, b >= B ? b : self(self, b, d + 1));
    };
    Goals have, need;
    // Stack order is P15, P14, ..., P1. Already visited shared nodes have
    // emitted all their requirements into the source or the accumulated union.
    for (Id i = 1; i < m.args.size(); ++i) {
        w.emitted.clear();
        Id root = visit(visit, m.args[i], 0);
        w.require_word(root);
        Goals& dest = i == 1 ? have : need;
        dest.insert(w.emitted.begin(), w.emitted.end());
    }
    return cover(w, have, need);
}

bool siblings() {
    Words w(20);
    Goals have, need;
    for (int i = 1; i <= 4; ++i) {
        Graph g(w);
        g.read(w);
        Goals part = g.goals(g.root());
        std::cout << part.size() << ' ';
        Goals& dest = i == 4 ? have : need;
        dest.insert(part.begin(), part.end());
    }
    return cover(w, have, need);
}

// Try a single interior node as a sufficient subproblem. Conditional leaves
// are the node's obligations and their immediate consequences.
bool factor(Words& w, const Graph& g, Id candidate) {
    if (candidate < 4 || candidate >= g.root() || !g.reachable(g.root())[candidate])
        return false;
    Goals src = g.goals(candidate);
    Goals targets = g.goals(g.root());
    for (Id a : src) {
        w.status[a] = 2;
        w.expand(a);
        for (Id b : w.emitted) w.status[b] = 2;
    }
    for (Id a : targets) if (!w.prove(a, 150000)) return false;
    std::cout << candidate << ' ' << src.size() << ' ' << targets.size()
              << ' ' << w.finished << '\n';
    return true;
}

// Unconditional proofs first. Search for one proper subterm whose words
// cover the rest after at most one expansion on each side. Recheck any
// proposal with factor in a fresh arena, without the discovery cache.
bool discover(Words& w, const Graph& g) {
    Goals residual;
    for (Id a : g.goals(g.root()))
        if (!w.prove(a, 120000)) residual.insert(a);
    if (residual.empty()) return false;
    auto used = g.reachable(g.root());
    for (Id i = 4; i < g.root(); ++i) if (used[i]) {
        Goals src = g.goals(i), known = src;
        for (Id a : src) {
            w.expand(a);
            known.insert(w.emitted.begin(), w.emitted.end());
        }
        bool ok = true;
        for (Id a : residual) {
            if (known.count(a) || w.status[a] == 2) continue;
            w.expand(a);
            for (Id b : w.emitted) if (!known.count(b) && w.status[b] != 2) ok = false;
            if (!ok) break;
        }
        if (ok) {
            std::cout << i << ' ' << residual.size() << '\n';
            return true;
        }
    }
    return false;
}

int main(int argc, char** argv) try {
    if (argc < 2) return 1;
    std::string mode(argv[1]);
    if (mode == "head") return first_head() ? 0 : 1;
    if (mode == "siblings") return siblings() ? 0 : 1;
    bool large = mode == "uniform" || mode == "large";
    Words w((mode == "discover" || large) ? 26 : 24, mode == "uniform");
    Graph g(w);
    g.read(w);
    if (mode == "implies") {
        Graph consequence(w);
        consequence.read(w);
        return cover(w, g.goals(g.root()), consequence.goals(consequence.root())) ? 0 : 1;
    }
    if (mode == "discover") return discover(w, g) ? 0 : 1;
    if (mode == "factor" && argc == 3)
        return factor(w, g, std::stoul(argv[2])) ? 0 : 1;
    if (mode == "prove" || large) {
        Goals need = g.goals(g.root());
        for (Id a : need) if (!w.prove(a, large ? 700000 : 150000)) return 1;
        std::cout << w.finished << '\n';
        return 0;
    }
    return 1;
} catch (const Limit&) {
    return 1;
}
