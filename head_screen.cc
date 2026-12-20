// Count weak-head and under-binder steps for a stream of fixed-size BLC codes.
// External variables are opaque. An unfinished run makes no divergence claim.
#define LAMBWEH_FILTER_LIBRARY
#include "filter.cc"
#include <vector>

struct Closure {
  int x, env;
};
struct Link {
  Closure arg;
  int next;
};
struct Probe : Filter {
  std::vector<Closure> args;
  std::vector<Link> env;
  void run(U b, int n, int fuel) {
    bits = b;
    at = n;
    pos = 65;
    int x = read(), e = -1;
    assert(at == 0);
    args.clear();
    env.clear();
    int weak = -1, under = 0, steps = 0;
    for (;;) {
      auto [f, a, w] = ns[x];
      if (f > 0) {
        if (ns[a].f < 0) {
          int i = ns[a].x, k = e;
          while (i--)
            k = env[k].next;
          args.push_back(env[k].arg);
        } else {
          args.push_back({a, e});
        }
        x = f;
      } else if (!f) {
        Closure value;
        if (args.empty()) {
          if (weak < 0)
            weak = steps;
          value = {-++under, -1};
        } else {
          if (steps >= fuel) {
            printf("%llx %d -1 -1 -1 -1\n", (unsigned long long)b, weak);
            return;
          }
          ++steps;
          value = args.back();
          args.pop_back();
        }
        env.push_back({value, e});
        e = int(env.size()) - 1;
        x = a;
      } else {
        while (a--)
          e = env[e].next;
        auto v = env[e].arg;
        if (v.x < 0) {
          printf("%llx %d %d %d %d %zu\n", (unsigned long long)b, weak, steps,
                 under, -v.x, args.size());
          return;
        }
        x = v.x;
        e = v.env;
      }
    }
  }
};
int main(int argc, char **argv) {
  if (argc != 3)
    return 1;
  int n = atoi(argv[1]), fuel = atoi(argv[2]);
  if (n < 4 || n > 55 || fuel < 0 || fuel > 20000000)
    return 1;
  Probe p;
  unsigned long long b;
  while (scanf("%llx", &b) == 1)
    p.run(b, n, fuel);
}
