// Check the suffixes along child 13. See note 103.
#include "rigid_machine.h"

struct Proof : Machine {
    Id h(Id a) { return add(a, H); }
    Id b(Id a) { return add(a, B); }
    Id j(Id a) { return add(a, h(a)); }
    Id q(Id a) { return j(b(b(a))); }
    Id r = 0, l = 0;
    Id packet(Id u, Id a = X) {
        Id t = add(add(q(add(h(r), u)), a), X);
        return add(t, add(add(q(add(b(u), t)), X), X));
    }
    Id single(Id u) { return packet(u, add(add(q(add(j(r), u)), X), X)); }
    Id last(Id k) {
        Id u = b(k);
        Id w = add(h(l), u);
        Id t = packet(w, add(add(q(add(j(r), w)), single(add(j(l), u))), X));
        return add(add(t, single(add(b(u), t))), X);
    }
    Id left(Id a) {
        if (a <= Y || a >= nodes.size())
            throw std::runtime_error("expected a node");
        return nodes[a].u;
    }
    Id right(Id a) {
        left(a);
        if (nodes[a].v >= B)
            throw std::runtime_error("expected application");
        return nodes[a].v;
    }
    bool check() {
        if (args.size() != 15 || head != X ||
            !std::equal(base.begin(), base.end(), args.begin() + 3))
            return false;
        // T14 and T15 contain exact suspended forms of the earlier prefix.
        Id a = args[1];
        for (int i = 0; i < 4; i++)
            a = left(a);
        Id t = left(left(a));
        Id v = right(right(t));
        Id z = add(b(h(j(F))), v);
        if (single(z) != args[1] || !rigid(v) || head != X || scratch.size() != 13 ||
            !std::equal(scratch.begin(), scratch.end(), args.begin() + 2))
            return false;
        a = args[0];
        for (int i = 0; i < 6; i++)
            a = left(a);
        t = left(left(a));
        Id k = left(right(right(t)));
        return last(k) == args[0] && rigid(k) && head == X && scratch.size() == 14 &&
               std::equal(scratch.begin(), scratch.end(), args.begin() + 1);
    }
    std::vector<Id> base;
    void require(bool test) {
        if (!test)
            throw std::runtime_error("failed path identity");
    }
    std::vector<Id> twelve, nine, three;
    void descend(unsigned pos) {
        require(head == X && pos >= 1 && pos <= args.size());
        expose(args[args.size() - pos], args, false);
    }
    void same(const std::vector<Id> &reference, unsigned prefix) {
        require(head == X && args.size() == reference.size());
        require(std::equal(reference.end() - prefix, reference.end(), args.end() - prefix));
    }
    // A group of three large heads, always entering at the chosen child.
    void large(unsigned pos) {
        descend(pos);
        require(check());
        descend(13);
        require(check());
        descend(13);
        require(check());
        descend(13);
    }
    void middle(unsigned pos) {
        large(pos);
        same(twelve, 11);
        descend(12);
    }
    void small(unsigned pos) {
        middle(pos);
        same(nine, 6);
        require(args[0] == X && args[1] == X);
        descend(7);
    }

    void run() {
        share(23);
        r = b(h(h(F)));
        l = b(j(h(F)));
        expose(add(F, F), args, false);
        require(steps == 1002615 && args.size() == 15);
        base.assign(args.begin() + 3, args.end());
        Id u = add(h(l), h(j(F)));
        // T12 has three operands after Q. Its operator contains U.
        Id t12 = args[3];
        for (int i = 0; i < 4; i++)
            t12 = left(t12);
        require(left(left(left(left(t12)))) == u);
        Id t13 = args[2], a = right(left(t13)), d = right(t13);
        Id t = left(left(left(left(left(t13)))));
        Id v = right(t);
        require(t == add(b(u), v) && add(add(q(t), a), d) == t13);
        require(rigid(v) && head == X && scratch == base);
        const unsigned expected[] = {150, 277, 288, 366, 377, 403, 414, 14};
        std::map<unsigned, unsigned> costs;
        for (unsigned i = 1; i <= 2187; i++) {
            require(check());
            auto old = steps;
            expose(args[2], args, false);
            unsigned k = 0;
            for (unsigned n = i; n % 3 == 0; n /= 3)
                ++k;
            require(steps - old == expected[k]);
            ++costs[steps - old];
            if (i == 2)
                require(args[2] == add(add(b(a), d), X));
        }
        require(args.size() == 12 && head == X);
        twelve = args;
        for (unsigned i = 0; i < 12; i++)
            require(twelve[i] != base[i]);
        for (unsigned i = 1; i <= 80; i++) {
            large(12);
            same(twelve, 11);
        }
        descend(12);
        require(args.size() == 9 && args[0] == X && args[1] == X);
        nine = args;
        for (unsigned i = 1; i <= 8; i++) {
            middle(7);
            same(nine, 6);
            require(args[0] == X && args[1] == X);
        }
        descend(7);
        require(args.size() == 3);
        three = args;
        std::cout << "At three arguments, total beta steps from original: " << steps + 1
                  << "\n";
        // Show that the last branch only asks for previously seen siblings.
        for (unsigned i = 1; i <= 2; i++) {
            small(3);
            same(three, 2);
        }
        for (unsigned expectedSize : {1u, 1u, 0u}) {
            descend(args.size());
            require(args.size() == expectedSize);
        }
        // Conversely, the middle child already forces every earlier sibling.
        args = three;
        auto old = steps;
        middle(2);
        for (unsigned i = 0; i < 3; i++) {
            same(nine, 6);
            middle(7);
        }
        same(nine, 6);
        descend(7);
        same(three, 1);
        require(steps - old == 2011);
        std::cout << "Middle child covers all prefix obligations.\n";
        for (auto [cost, n] : costs)
            std::cout << cost << " " << n << "\n";
        std::cout << "records " << nodes.size() << "\n";
    }
};
int main() {
    Proof p;
    try {
        p.run();
    } catch (Limit &) {
        std::cerr << "Budget exhausted\n";
        return 2;
    }
}
