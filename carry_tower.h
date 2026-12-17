#pragma once
// Continuation of branch_clock.cc after the two P17 blocks. See note 62.
#include <array>

// A letter records the exposed arity, actual beta cost and reverse argument
// index. Distinguish block calls and end-of-lead markers from raw letters.
struct WordCheck {
    using Letter = std::array<Count, 3>;
    using Trace = std::vector<Letter>;
    Trace first, suffix, lead;
    enum Shape { Other, Unary, Extended, Earlier };
    std::vector<Shape> shape;
    Id scale = 0;
    std::size_t pos = 0;
    Count changes = 0, preserved = 0;

    void enter(Id i) {
        if (i > 2) throw Limit{};
        scale = i;
        pos = 0;
    }
    void emit(Letter a) {
        if (!scale) first.push_back(a);
        else if (pos >= first.size() || a != first[pos]) throw Limit{};
        ++pos;
    }
    void block(Id i) { emit({H, i, 0}); }
    void finish() const {
        if (pos != first.size()) throw Limit{};
    }

    // Only a zero-cost unary head third from the end of the middle
    // changes arity. Keep all the other letters, including earlier ones.
    void compare() {
        static const Trace prefix[] = {
            {{5,8,2}, {6,6,3}, {1,2,0}},
            {{5,8,2}, {6,6,4}, {2,2,0}, {2,4,1}},
            {{5,8,2}, {6,6,4}, {2,2,1}, {19,40,0}, {2,4,1}}
        };
        auto& p = prefix[scale];
        Id tail = scale ? 40 : 0;
        if (lead.size() < p.size() + tail || !std::equal(p.begin(), p.end(), lead.begin()))
            throw Limit{};
        if (scale) {
            if (suffix.empty()) suffix.assign(lead.end()-tail, lead.end());
            if (!std::equal(suffix.begin(), suffix.end(), lead.end()-tail)) throw Limit{};
        }
        for (std::size_t i = p.size(); i < lead.size()-tail; ++i) {
            auto a = lead[i];
            if (a == Letter{1,0,0}) {
                if (!scale && shape[i] == Unary) {
                    if (i + 3 != lead.size()) throw Limit{};
                    ++changes;
                    a[0] = 2;
                } else {
                    if (shape[i] != Earlier || i + 3 >= lead.size()-tail) throw Limit{};
                    if (!scale) ++preserved;
                }
            }
            emit(a);
            // A binary head already present at scale one is distinct
            // from the new one. Verify the inserted child is a variable.
            if (a == Letter{2,0,0})
                emit({B, 1, shape[i] == Unary || shape[i] == Extended});
        }
        emit({B, 0, 0});
    }
    void step(Branch& b) {
        auto& m = b.m;
        if (lead.empty()) shape.clear();
        Id x = b.x;
        Count before = b.m.steps;
        Id j = b.step();
        Count cost = m.steps - before;
        lead.push_back({m.args.size(), cost, j});
        Shape tag = Other;
        if (!cost && !j && (m.args.size() == 1 || m.args.size() == 2)) {
            // These extra constructor tests are also demands on a learned
            // pattern. A negative test on a hole would not survive replay.
            auto app = [&](Id a) {
                if (a <= F || a >= B || m.nodes[a].v >= B) throw Limit{};
                if (a < m.inspected.size()) m.inspected[a] = 1;
                return m.nodes[a];
            };
            auto [head, child] = app(x);
            if (m.args.size() == 1) {
                if (head != X) throw Limit{};
                Id last = app(child).v;
                if (last == X) tag = Unary;
                else { app(last); tag = Earlier; }
            } else {
                auto [v, first_arg] = app(head);
                if (v != X) throw Limit{};
                if (first_arg == X) {
                    if (app(child).v != X) throw Limit{};
                    tag = Extended;
                } else app(first_arg);
            }
        }
        shape.push_back(tag);
    }
};

// The very same search is run at each scale. The only seed supplied to
// it is the tick return and the alignment of the initial block.
struct Scale {
    Return tick;
    std::array<Return, 35> w;

    void next(Branch& b, WordCheck* check = nullptr) {
        if (check) check->lead.clear();
        for (Id fuel = 128; fuel; --fuel) {
            if (tick.apply(b)) {
                if (check) check->compare();
                b.collect();
                return;
            }
            if (check) check->step(b);
            else b.step();
        }
        throw Limit{};
    }
    void advance(Branch& b, Id n, WordCheck* check = nullptr) {
        for (Id i = 0; i < n; ++i) next(b, check);
    }
    static void use(Branch& b, Return& r) {
        if (!r.apply(b)) throw Limit{};
        b.collect();
    }

    // Start the new return just after its first lead. Include that lead
    // in the comparison on scales 2 and 3.
    void begin(Branch& b, WordCheck& check, Id scale) {
        check.enter(scale);
        check.lead.clear();
        Id length[] = {5, 46, 47};
        for (Id j = 0; j < length[scale]; ++j) check.step(b);
        if (scale) check.compare();
        tick.begin(b);
    }

    void build(Branch& b, WordCheck& check) {
        tick.finish(b);
        tick.print("V");
        advance(b, check.scale ? 1684 : 1685, &check);
        check.changes = check.preserved = 0;
        w[0].begin(b);
        advance(b, 297061, &check);
        w[0].finish(b);
        w[0].print("W0");
        if (!check.scale) std::cout << "direct " << check.changes << ' ' << check.preserved << '\n';
        // Move to a common origin after the two large initial carries.
        for (Id i = 1; i <= 485; ++i) {
            for (Id fuel = 600; !w[0].apply(b); --fuel) {
                if (!fuel) throw Limit{};
                next(b, &check);
            }
            check.block(0);
        }
        advance(b, 435, &check);
        b.m.collect(b.x);
        Branch base = b;
        std::cout << "anchor " << base.total.heads << ' ' << base.total.beta << '\n';

        // Use the largest subblock available. A failed match is side-effect
        // free. Each gap is a string of direct ticks and prior block calls.
        for (Id i = 0; i < 34; ++i) {
            check.changes = check.preserved = 0;
            b = base;
            auto& result = w[i+1];
            result.begin(b);
            use(b, w[i]);
            check.block(i);
            std::cout << "carry " << i;
            for (Id side = 0; side < 2; ++side) {
                Id ticks = 0;
                for (Id fuel = 4096; ; --fuel) {
                    if (!fuel) throw Limit{};
                    int k = i;
                    while (k >= 0 && !w[k].apply(b)) --k;
                    if (k < 0) {
                        next(b, &check);
                        ++ticks;
                    } else {
                        check.block(k);
                        std::cout << ' ' << ticks << ' ' << k;
                        ticks = 0;
                        b.collect();
                        if (k == int(i)) break;
                    }
                }
            }
            std::cout << '\n';
            result.finish(b);
            result.print("W" + std::to_string(i+1));
            if (!check.scale) std::cout << "direct " << check.changes << ' ' << check.preserved << '\n';
        }
        check.finish();
        std::cout << "end " << b.total.heads << ' ' << b.total.beta << '\n';
    }

    void close(Branch& b) {
        for (int i = 0; i < 2; ++i) {
            use(b, w[5]);
            advance(b, 435);
        }
        use(b, w[34]);
    }
};

// Connect three successive scales by actual paths, with no snapshots
// from the experimental search. The numbers here are candidate cuts.
struct Tower {
    WordCheck check;
    Scale first, second, third;
    Return f, e, r, c;
    Branch b;

    void raw(Id n) { for (Id i = 0; i < n; ++i) b.step(); }
    void at(Id n, Return& t) {
        raw(n);
        Scale::use(b, t);
    }
    void learn(Return& t, Id count) {
        t.begin(b);
        Scale::use(b, f);
        for (Id i = 1; i < count; ++i) {
            for (Id fuel = 128; !f.apply(b); --fuel) {
                if (!fuel) throw Limit{};
                b.step();
            }
            b.collect();
        }
        t.finish(b);
    }
    // K is a cut within the old gap. Return to the cut after P16.
    void cross(Clock& clock, Return& p) {
        std::swap(b, clock.b);
        clock.advance(Clock::G - Clock::K0);
        Scale::use(clock.b, p);
        clock.advance(Clock::K0);
        std::swap(b, clock.b);
    }

    void one(Clock& lower, Return& p, Clock& higher, Return& big) {
        higher.advance(Clock::K0);
        b = std::move(higher.b);
        first.begin(b, check, 0);
        raw(40);
        cross(lower, p);
        raw(70);
        cross(higher, big);
        first.build(b, check);
    }

    void two(Clock& lower, Return& p) {
        first.next(b);
        raw(71);
        b.m.collect(b.x);
        Branch saved = b;
        f.begin(b);
        cross(lower, p);
        f.finish(b);
        b = std::move(saved);
        learn(e, 99022);
        first.advance(b, 1689);
        first.close(b);
        first.next(b);
        at(71, e);

        c.begin(b);
        for (Id i = 0; i < 3; ++i) {
            first.advance(b, i ? 1690 : 1689);
            first.close(b);
        }
        first.next(b);
        c.finish(b);
        raw(72);
        learn(r, 99021);
        Scale::use(b, c);
        at(72, r);
        Scale::use(b, c);
        auto rest = [&]() {
            Scale::use(b, c);
            for (Id j = 0; j < 2; ++j) {
                at(72, r);
                Scale::use(b, c);
            }
        };
        for (Id i = 0; i < 3; ++i) { at(46, e); rest(); }
        second.begin(b, check, 1);
        Scale::use(b, e);
        rest();
        second.build(b, check);
    }

    void three() {
        second.next(b);
        Return u, a;
        auto left = [&]() {
            first.advance(b, 1689);
            first.close(b);
            first.next(b);
            at(71, e);
        };
        auto right = [&]() {
            Scale::use(b, c);
            for (Id j = 0; j < 2; ++j) {
                at(72, r);
                Scale::use(b, c);
            }
            second.advance(b, 1688);
            second.close(b);
            second.next(b);
        };
        // Train two different returns after the same 30-head lead-in.
        for (int i = 0; i < 2; ++i) {
            at(45, f);
            at(70, e);
            if (i == 0) {
                left();
                left();
                right();
            } else {
                raw(30);
                u.begin(b);
                Scale::use(b, first.tick);
                first.advance(b, 1688);
                first.close(b);
                first.next(b);
                at(71, e);
                u.finish(b);
                raw(30);
                a.begin(b);
                Scale::use(b, first.tick);
                first.advance(b, 1688);
                first.close(b);
                first.next(b);
                at(71, e);
                right();
                a.finish(b);
            }
        }
        for (int i = 0; i < 6; ++i) {
            at(45, f);
            at(70, e);
            at(30, u);
            at(30, a);
        }
        auto triple = [&]() {
            at(30, a);
            at(33, a);
            at(33, a);
        };
        auto twice = [&]() {
            for (int i = 0; i < 2; ++i) {
                at(73, r);
                triple();
            }
        };
        at(33, a);
        at(33, a);
        twice();
        for (int i = 0; i < 3; ++i) { at(47, e); triple(); twice(); }
        third.begin(b, check, 2);
        Scale::use(b, e);
        triple();
        twice();
        third.build(b, check);
    }

    void run(Clock& lower, Return& p, Clock& higher, Return& big) {
        std::cout << "tower\n";
        one(lower, p, higher, big);
        two(lower, p);
        three();
        std::cout << "letters " << check.pos << '\n';
    }
};
