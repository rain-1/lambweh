// Learn finite symbolic returns on the branch of notes 58 and 60.
// Each return is run once, projected onto the part of its input actually
// inspected, then replayed only after matching that projection. Note 61.
#include "rigid_machine.h"
#include <boost/multiprecision/cpp_int.hpp>
#include <string>
#include <unordered_map>
#include <utility>

using Wide = boost::multiprecision::cpp_int;
using Count = std::uint64_t;

struct Totals {
    Wide heads = 0, beta = 0;
    Totals operator-(const Totals& t) const { return {heads - t.heads, beta - t.beta}; }
    void add(const Totals& t) {
        heads += t.heads;
        beta += t.beta;
    }
};

struct Branch {
    Machine m;
    Id x;
    Totals total;
    Branch() {
        m.bound = 42000000;
        x = m.add(F, F);
    }

    Id step(bool last = false) {
        auto prev = m.steps;
        auto& w = m.args;
        m.expose(x, w, false);
        total.add({1, m.steps - prev});
        Id j = !last && w.size() == 8 ? 3 : 0;
        if (!last) while (j < w.size() && !m.active[w[j]]) ++j;
        if (!last && j == 8 && w.size() == 8) {
            j = m.active[w[2]] ? 2 : 1;
            if (!m.active[w[j]]) throw Limit{};
        }
        if (j >= w.size()) throw Limit{};
        x = w[j];
        return j;
    }

    void collect() {
        if (m.nodes.size() > m.inspected.size() + 5500000) m.collect(x);
    }
};

struct Return {
    // Descent is chosen when training. Replay always follows those same
    // edges, so the contains-F bit of a hole is irrelevant.
    // Constructor and hole IDs share one namespace with the output.
    struct Input { Node term; bool hole; };
    std::vector<Input> input;
    std::vector<Node> output;
    std::vector<Id> binding;
    Id entry = 0, exit = 0, holes = 0;
    Totals cost;

    void begin(Branch& b) {
        if (entry || !b.m.inspected.empty() || b.x <= F) throw Limit{};
        b.m.collect(b.x);
        b.m.inspected.resize(b.m.nodes.size());
        entry = b.x;
        cost = b.total;
    }

    void finish(Branch& b) {
        auto& m = b.m;
        cost = b.total - cost;
        if (!entry || !cost.heads || b.x <= F) throw Limit{};
        std::unordered_map<Id, Id> names;
        input.resize(2);
        auto keep = [&](auto& self, Id x) -> Id {
            if (x <= F || x >= B) return x;
            if (names.count(x)) return names.at(x);
            if (x >= m.inspected.size()) throw Limit{};
            Id i = names[x] = input.size();
            input.push_back({{}, !m.inspected[x]});
            if (m.inspected[x]) {
                auto [u, v] = m.nodes[x];
                Id p = self(self, u), q = self(self, v);
                input[i].term = {p, q};
            } else ++holes;
            return i;
        };
        if (keep(keep, entry) != 2) throw Limit{};
        auto emit = [&](auto& self, Id x) -> Id {
            if (x <= F || x >= B) return x;
            if (names.count(x)) return names.at(x);
            // An old node outside the input pattern must not escape.
            if (x < m.inspected.size()) throw Limit{};
            auto [u, v] = m.nodes[x];
            Id p = self(self, u), q = self(self, v);
            output.push_back({p, q});
            return names[x] = input.size() + output.size() - 1;
        };
        exit = emit(emit, b.x);
        binding.resize(input.size() + output.size());
        m.inspected.clear();
    }

    bool apply(Branch& b) {
        if (!exit) throw Limit{};
        auto& m = b.m;
        std::fill(binding.begin(), binding.begin() + input.size(), H);
        binding[X] = X;
        binding[F] = F;
        auto match = [&](auto& self, Id p, Id a) -> bool {
            if (p <= F || p >= B) return p == a;
            if (a >= B) return false;
            if (binding[p] != H) return binding[p] == a;
            binding[p] = a;
            if (input[p].hole) return true;
            if (a <= F) return false;
            auto [u, v] = input[p].term;
            auto [l, r] = m.nodes[a];
            return self(self, u, l) && self(self, v, r);
        };
        if (!match(match, 2, b.x)) return false;
        // When learning a larger return, propagate the successful match's
        // demands. Failed probes do not change the branch.
        if (!m.inspected.empty()) {
            for (Id i = 2; i < input.size(); ++i) {
                Id a = binding[i];
                if (a < m.inspected.size() && !input[i].hole) m.inspected[a] = 1;
            }
        }
        auto get = [&](Id i) { return i >= B ? i : binding[i]; };
        Id i = input.size();
        for (auto [u, v] : output) binding[i++] = m.add(get(u), get(v));
        b.x = get(exit);
        b.total.add(cost);
        return true;
    }

    void print(const std::string& name) const {
        std::cout << name << ' ' << cost.heads << ' ' << cost.beta
                  << ' ' << input.size()-2 << ' ' << holes << ' ' << output.size()
                  << '\n';
    }
};

// Compare the two scales entry by entry, including which previously
// checked words stand for repeated runs. No digest or sampling.
struct Comparison {
    struct Event { Id heads; Count beta; };
    std::vector<Event> tape;
    bool second = false;
    std::size_t pos = 0;
    int gap = -1;
    Id exceptions = 0;

    void record(Id h, Count beta, Count offset = 0) {
        if (!second) {
            tape.push_back({h, beta});
            return;
        }
        if (pos >= tape.size()) throw Limit{};
        auto [u, v] = tape[pos++];
        if (h == u && beta == v) return;
        if (offset != 2134655467) throw Limit{};
        bool first = gap == 15 && u == 17 && v == 650 && h == 31 && beta == 1106;
        bool next = gap == 16 && u == 31 && v == 1155 && h == 30 && beta == 1114;
        if (!first && !next) throw Limit{};
        ++exceptions;
    }

    void lead(Id n, Count beta, Count offset) {
        if (second) {
            if (n < 40 || beta < 1487) throw Limit{};
            n -= 40;
            beta -= 1487;
        }
        record(n, beta, offset);
    }
};

// A tick consists of a short lead-in and one application of T. All
// higher lengths are in ticks. A schedule can propose a cut but cannot
// authorize a jump. Every jump requires a successful structural match.
struct Clock {
    Branch b;
    Return tick, small, medium, large;
    static constexpr Count S = 1334, M = 973689, L = 2131730136;
    static constexpr Count G = 6402017981ULL, K0 = 2134655467ULL;
    Count elapsed = 0;
    Comparison* log = nullptr;

    static Id valuation(Id n) {
        Id r = 0;
        while (n && n % 3 == 0) { ++r; n /= 3; }
        return r;
    }
    static Id carry(Id n) {
        Id r = valuation(n);
        return !r ? 0 : r == 1 ? 411 : 416 + r;
    }

    Id one() {
        Count prev = b.m.steps;
        for (Id t = 0; t < 128; ++t) {
            if (tick.apply(b)) {
                if (log) log->lead(t, b.m.steps - prev, elapsed);
                ++elapsed;
                b.collect();
                return t - (log && log->second ? 40 : 0);
            }
            b.step();
        }
        throw Limit{};
    }

    void account(Count length) {
        if (log) log->record(H, length);
        elapsed += length;
        b.collect();
    }

    void use(Return& r, Count length) {
        if (!r.apply(b)) throw Limit{};
        account(length);
    }

    void advance(Count distance) {
        Count end = elapsed + distance;
        while (elapsed < end) {
            auto jump = [&](Return& r, Count n) {
                if (!r.exit || n > end - elapsed || !r.apply(b)) return false;
                account(n);
                return true;
            };
            if (!jump(large, L) && !jump(medium, M) && !jump(small, S)) one();
        }
    }

    void start() {
        for (Id i = 0; i < 81; ++i) b.step(true);
        for (Id i = 0; i < 1474984; ++i) { b.step(); b.collect(); }
        tick.begin(b);
        for (Id i = 0; i < 1474510; ++i) { b.step(); b.collect(); }
        tick.finish(b);
    }

    void first_clock() {
        // At the larger scale the first lead and T are already complete.
        for (Id i = log->second; i < 1687; ++i) one();
        small.begin(b);
        advance(S);
        small.finish(b);

        Count start = elapsed;
        medium.begin(b);
        for (Id n = 1; n <= 727; ++n) {
            Id r = valuation(n);
            if (r) {
                if (one() != 8) throw Limit{};
                for (Id j = 0; j < r + 3; ++j) if (one() != 4) throw Limit{};
                if (one() != 5 || one() != 5) throw Limit{};
            }
            if (one() != (r ? 17u : 18u)) throw Limit{};
            use(small, S);
        }
        advance(S);
        if (elapsed - start != M) throw Limit{};
        medium.finish(b);
    }

    void second_clock() {
        advance(1769);
        use(medium, M);
        Count start = elapsed;
        large.begin(b);
        advance(1769);
        use(medium, M);
        for (Id n = 1; n <= 2185; ++n) {
            advance(1347 + carry(n));
            use(medium, M);
        }
        if (elapsed - start != L) throw Limit{};
        large.finish(b);
    }

    Return tower(Comparison& comparison) {
        log = &comparison;
        first_clock();
        second_clock();
        tick.print("T");
        small.print("S");
        medium.print("M");
        large.print("L");
        advance(1950072);
        use(large, L);
        b.m.collect(b.x);
        Branch base = b;
        std::cout << "base " << base.total.heads << ' ' << base.total.beta << '\n';

        Return p;
        elapsed = 0;
        p.begin(b);
        for (Id n = 2; n <= 2185; ++n) {
            advance(1950072 + carry(n));
            use(large, L);
        }
        if (elapsed != 4659957875290ULL) throw Limit{};
        p.finish(b);
        p.print("P0");

        // Rebuild each longer prefix at the same anchor. Only the last
        // one counts towards the path. Both gaps are checked separately.
        for (int i = 0; i < 16; ++i) {
            log->gap = i;
            b = base;
            Return next;
            next.begin(b);
            if (!p.apply(b)) throw Limit{};
            Count gap = 0;
            for (int j = 0; j < 2; ++j) {
                elapsed = 0;
                Id before = log->exceptions;
                for (Id fuel = 3000; !p.apply(b); --fuel) {
                    if (!fuel) throw Limit{};
                    if (large.apply(b)) account(L);
                    else if (medium.apply(b)) account(M);
                    else if (small.apply(b)) account(S);
                    else one();
                }
                if (j && elapsed != gap) throw Limit{};
                if (log->second && i == 15 && log->exceptions != before + 1)
                    throw Limit{};
                gap = elapsed;
            }
            next.finish(b);
            std::cout << "gap " << i << ' ' << gap << '\n';
            next.print("P" + std::to_string(i + 1));
            p = std::move(next);
        }
        log->gap = -1;
        log = nullptr;
        std::cout << "path " << b.total.heads << ' ' << b.total.beta << '\n';
        return p;
    }

    // Reuse a learned 99,020-step suffix. The remaining step straddles
    // the cut into the next clock. See note 61 for the alignment.
    void lift(Return& p, Clock& higher, Comparison& comparison, Comparison& extra) {
        elapsed = 0;
        std::vector<Return> variants;
        auto step = [&]() {
            for (auto& r : variants) {
                if (r.apply(b)) { b.collect(); return; }
            }
            if (variants.size() >= 256 || !b.m.inspected.empty()) throw Limit{};
            auto& r = variants.emplace_back();
            r.begin(b);
            advance(G);
            if (!p.apply(b)) throw Limit{};
            r.finish(b);
        };

        // The first two repeats also give the lower-scale reference for
        // the extra carry tested after the main comparison.
        log = &extra;
        for (int i = 0; i < 2; ++i) {
            elapsed = 0;
            advance(K0);
            advance(G - K0);
            if (!p.apply(b)) throw Limit{};
        }
        log = nullptr;
        std::cout << "extension " << b.total.heads << ' ' << b.total.beta << '\n';
        for (Id i = 0; i < 5*99021 + 2; ++i) step();
        Return suffix;
        suffix.begin(b);
        for (Id i = 0; i < 99020; ++i) step();
        suffix.finish(b);
        suffix.print("suffix");
        std::cout << "variants " << variants.size() << '\n';
        advance(K0);
        comparison.second = true;
        Count prev = b.m.steps;
        for (Id i = 0; i < 44; ++i) b.step();
        comparison.lead(44, b.m.steps - prev, 0);
        higher.tick.begin(b);
        advance(G - K0);
        if (!p.apply(b) || !suffix.apply(b)) throw Limit{};
        advance(K0);
        higher.tick.finish(b);
        higher.b = std::move(b);
        higher.elapsed = 1;
    }

    void extend(Return& p, Clock& lower, Return& lower_p, Comparison& reference) {
        // At the same offset as the previous exceptional lead, insert a
        // shortened tick. It leaves out the entire 99,020-return suffix.
        log = &reference;
        log->second = true;
        log->gap = 16;
        for (int i = 0; i < 2; ++i) {
            elapsed = 0;
            advance(K0);
            Totals before = b.total;
            for (int j = 0; j < 45; ++j) b.step();
            lower.b = std::move(b);
            lower.advance(G - K0);
            if (!lower_p.apply(lower.b)) throw Limit{};
            lower.advance(K0);
            b = std::move(lower.b);
            Totals extra = b.total - before;
            std::cout << "short " << extra.heads << ' ' << extra.beta << '\n';
            advance(G - K0);
            if (!p.apply(b)) throw Limit{};
            if (log->exceptions != Id(i+1)) throw Limit{};
        }
        if (log->pos != log->tape.size()) throw Limit{};
        log = nullptr;
        std::cout << "extension " << b.total.heads << ' ' << b.total.beta << '\n';
    }
};

#include "carry_tower.h"

int main(int argc, char** argv) try {
    if (argc > 2 || (argc == 2 && std::string(argv[1]) != "--tower")) return 1;
    Comparison comparison, extra;
    Clock lower, higher;
    lower.start();
    auto p = lower.tower(comparison);
    lower.lift(p, higher, comparison, extra);
    auto big = higher.tower(comparison);
    if (comparison.pos != comparison.tape.size() || comparison.exceptions != 2)
        throw Limit{};
    std::cout << "comparison " << comparison.pos << ' ' << comparison.exceptions << '\n';
    higher.extend(big, lower, p, extra);
    if (argc == 2) Tower{}.run(lower, p, higher, big);
} catch (Limit&) {
    std::cerr << "Inconclusive branch replay.\n";
    return 2;
}
