// Exact-length closed BLC enumeration. Run normal order through lambdas and
// every argument of a variable. Save every input that exceeds a budget.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <omp.h>
using U = uint64_t;
struct Node {
  int f, x, need;
}; // f=0 lambda, f=-1 index
constexpr int bound = 4096;
struct Machine {
  Node ns[bound];
  int pos, beta, work;
  int var(int i) { return i + 1; }
  int node(int f, int x) {
    if (pos >= bound)
      throw 1;
    ns[pos] = {f, x,
               f ? std::max(ns[f].need, ns[x].need)
                 : std::max(0, ns[x].need - 1)};
    return pos++;
  }
  Machine() {
    for (int i = 0; i < 64; i++)
      ns[var(i)] = {-1, i, i + 1};
  }
  int lift(int t, int n, int k) {
    if (ns[t].need <= k || !n)
      return t;
    if (--work < 0)
      throw 1;
    auto [f, x, w] = ns[t];
    if (f < 0) {
      if (x + n >= 64)
        throw 1;
      return var(x + n);
    }
    if (!f)
      return node(0, lift(x, n, k + 1));
    int a = lift(f, n, k);
    return node(a, lift(x, n, k));
  }
  int sub(int t, int arg, int k) {
    if (ns[t].need <= k)
      return t;
    if (--work < 0)
      throw 1;
    auto [f, x, w] = ns[t];
    if (f < 0)
      return x == k ? lift(arg, k, 0) : var(x - 1);
    if (!f)
      return node(0, sub(x, arg, k + 1));
    int a = sub(f, arg, k);
    return node(a, sub(x, arg, k));
  }
  int nf(int t, int depth = 0) {
    int begin = sp;
    for (;;) {
      if (--work < 0)
        throw 1;
      auto [f, x, w] = ns[t];
      if (f < 0) {
        assert(x < depth);
        int size = x + 2;
        while (sp > begin) {
          int u = stack[--sp];
          size += 2 + nf(u, depth);
        }
        return size;
      }
      if (!f) {
        if (sp == begin)
          return 2 + nf(x, depth + 1);
        if (--beta < 0)
          throw 1;
        t = sub(x, stack[--sp], 0);
      } else {
        if (sp == bound)
          throw 1;
        stack[sp++] = x;
        t = f;
      }
    }
  }
  int stack[bound], sp;
  U total = 0, hard = 0;
  int largest = 0;
  void run(int t, U code) {
    total++;
    sp = 0;
    work = 4096;
    beta = 128;
    assert(ns[t].need == 0);
    try {
      largest = std::max(largest, nf(t));
    } catch (int) {
      hard++;
#pragma omp critical
      printf("%llx\n", (unsigned long long)code);
    }
  }
  struct Frame {
    int f, depth;
  };
  // Prefix grammar. The pending stack records lambdas, function holes and
  // completed functions with argument holes. Each application adds one hole.
  template <class Visitor>
  void enumerate(int left, int d, int h, int holes, U code, Frame *frames,
                 Visitor &visitor) {
    if (left < 2 * holes)
      return;
    int saved = pos;
    for (int i = 0; i < d && i + 2 + 2 * (holes - 1) <= left; i++) {
      int bits = left - i - 2;
      if ((holes == 1) != (bits == 0))
        continue;
      U z = ((code + 1) << (i + 2)) - 2;
      int t = var(i), j = h;
      while (j && frames[j - 1].f >= 0) {
        --j;
        t = node(frames[j].f, t);
      }
      if (!j) {
        assert(bits == 0);
        visitor.run(t, z);
      } else {
        Frame copy[32];
        std::copy_n(frames, j, copy);
        copy[j - 1].f = t;
        enumerate(bits, copy[j - 1].depth, j, holes - 1, z, copy, visitor);
      }
      pos = saved;
    }
    if (left >= 2 + 2 * holes) {
      frames[h] = {0, d};
      enumerate(left - 2, d + 1, h + 1, holes, code << 2, frames, visitor);
      if (left >= 4 + 2 * holes) {
        frames[h] = {-1, d};
        enumerate(left - 2, d, h + 1, holes + 1, (code << 2) | 1, frames,
                  visitor);
      }
    }
  }
};
#ifndef REPLAY
int main(int argc, char **argv) {
  int n = argc == 2 ? atoi(argv[1]) : 42;
  if (n < 4 || n > 55)
    return 1;
  U total = 0, hard = 0;
  int largest = 0;
  // Partition by the number of initial lambdas with a separate variable case.
#pragma omp parallel for schedule(dynamic) reduction(+ : total, hard)          \
    reduction(max : largest)
  for (int job = 0; job < 32; job++) {
    Machine m;
    Machine::Frame fs[32];
    m.pos = 65;
    for (int i = 0; i < job; i++)
      fs[i] = {0, i};
    if (n - 2 * job >= 2) {
      int v = n - 2 * job - 2;
      if (v < job) {
        int t = m.var(v);
        for (int i = 0; i < job; i++)
          t = m.node(0, t);
        m.run(t, (U(1) << (v + 2)) - 2);
      }
      m.pos = 65;
      fs[job] = {-1, job};
      m.enumerate(n - 2 * job - 2, job, job + 1, 2, 1, fs, m);
    }
    total += m.total;
    hard += m.hard;
    largest = std::max(largest, m.largest);
  }
  fprintf(stderr, "n=%d total=%llu residual=%llu max_completed=%d\n", n,
          (unsigned long long)total, (unsigned long long)hard, largest);
}
#endif
