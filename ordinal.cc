// Shortest ordinal records. Reuse the exact closed census and capture-free
// beta.
#include <climits>
#define REPLAY
#include "census.cc"

struct Ordinals : Machine {
  int n;
  int size(int t) {
    auto [f, x, w] = ns[t];
    if (f < 0)
      return x + 2;
    return 2 + size(x) + (f ? size(f) : 0);
  }
  bool shorter(int t) {
    auto [f, x, w] = ns[t];
    if (f < 0)
      return false;
    if (f && !ns[f].f) {
      int old = pos;
      int bits = size(sub(ns[f].x, x, 0));
      pos = old;
      if (bits < size(t))
        return true;
    }
    return shorter(x) || (f && shorter(f));
  }
  // Masks of the free atoms Z,S,L in a residual. Higher bits are irrelevant.
  int mask(int t, int depth = 0) {
    auto [f, x, w] = ns[t];
    if (w <= depth)
      return 0;
    if (--work < 0)
      throw 1;
    if (f < 0)
      return x - depth < 3 ? 1 << (x - depth) : 0;
    if (!f)
      return mask(x, depth + 1);
    int a = mask(f, depth);
    return a | mask(x, depth);
  }
  // Return finite length, -1 for excluded, -2 for limit, -3 for unresolved.
  int observe(int t, int &succ) {
    int steps = 0;
    for (;;) {
      if (--work < 0)
        throw 1;
      auto [f, x, w] = ns[t];
      if (f < 0) {
        if (x == 0 && !sp)
          return succ;
        if (sp != 1)
          return -1;
        if (x == 2)
          return -2;
        if (x != 1)
          return -1;
        ++succ;
        t = stack[--sp];
      } else if (f) {
        if (sp >= bound)
          throw 1;
        stack[sp++] = x;
        t = f;
      } else {
        if (!sp)
          return -1;
        if (++steps >= 4) {
          int a = mask(t);
          for (int i = 0; i < sp && (a & 3) != 3; ++i)
            a |= mask(stack[i]);
          // Every well-founded tree needs Z. Without S it has value zero.
          if (!(a & 1) || (!(a & 2) && succ <= previous()))
            return -1;
          if (steps >= 32)
            return -3;
        }
        t = sub(x, stack[--sp], 0);
      }
    }
  }
  int previous() const {
    return n <= 6 ? 0 : n <= 18 ? 1 : n <= 23 ? 2 : n <= 27 ? 3 : INT_MAX;
  }
  void run(int t, U code) {
    total++;
    sp = 0;
    work = 12000;
    int succ = 0, status = -3;
    int old = pos;
    try {
      if (shorter(t))
        return;
      stack[sp++] = var(0);
      stack[sp++] = var(1);
      stack[sp++] = var(2);
      status = observe(t, succ);
    } catch (int) {
    }
    pos = old;
    if (status == -1 || (status >= 0 && status <= previous()))
      return;
    printf("%d %llx %d %d\n", n, (unsigned long long)code, status, succ);
  }
};

int main(int argc, char **argv) {
  if (argc != 2)
    return 1;
  Ordinals m;
  int n = m.n = atoi(argv[1]);
  if (n < 4 || n > 45)
    return 1;
  m.pos = 65;
  Machine::Frame fs[32];
  m.enumerate(n, 0, 0, 1, 0, fs, m);
  fprintf(stderr, "%d %llu\n", n, (unsigned long long)m.total);
}
