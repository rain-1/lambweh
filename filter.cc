// Second pass for the exact-length scan. 0 exact halt, 1 inconclusive,
// 2 productive prefix, 3 pump, 4 recurring full normalization request.
#define REPLAY
#include "census.cc"
#include <cstring>
#include <vector>
struct Filter : Machine {
  U bits;
  int at;
  bool shrink, head_only = false;
  int read(int depth = 0) {
    if (at < 2)
      throw 8;
    if ((bits >> (at - 1)) & 1) {
      int i = -1;
      while (at && ((bits >> --at) & 1))
        i++;
      if (i < 0 || i >= depth || ((bits >> at) & 1))
        throw 8;
      return var(i);
    }
    at -= 2;
    if ((bits >> at) & 1) {
      int f = read(depth);
      return node(f, read(depth));
    }
    return node(0, read(depth + 1));
  }
  bool eq(int a, int b) {
    if (a == b)
      return true;
    if (--work < 0)
      throw 1;
    int f = ns[a].f, g = ns[b].f;
    return (f > 0 ? g > 0 && eq(f, g) : f == 0 && g == 0) &&
           eq(ns[a].x, ns[b].x);
  }
  // Variables bound inside the term are assumed productive. No such
  // assumption can be made for free variables.
  bool good(int a, int depth = 0) {
    if (--work < 0)
      throw 1;
    auto [f, x, w] = ns[a];
    if (f < 0)
      return x < depth;
    if (f)
      return good(f, depth) && good(x, depth);
    if (ns[x].f <= 0)
      return false;
    while (ns[ns[x].f].f > 0)
      x = ns[x].f;
    return good(x, depth + 1);
  }
  int small(int a) {
    if (--work < 0)
      throw 1;
    auto [f, x, w] = ns[a];
    if (f < 0)
      return a;
    int g = f ? small(f) : 0, y = small(x);
    if (g && ns[g].f == 0)
      return sub(ns[g].x, y, 0);
    return f == g && x == y ? a : node(g, y);
  }
  int path[bound], seen[bound], height[bound];
  int visit(int t, int d, int base) {
    if (d > 512)
      throw 1;
    int begin = sp, top = base;
    for (int j = 0; j < d; j++)
      if (eq(t, path[j]))
        throw 4;
    path[d] = t;
    for (;;) {
      if (--work < 0)
        throw 1;
      auto [f, x, w] = ns[t];
      if (f < 0) {
        int b = x + 2;
        while (sp > begin) {
          int z = stack[--sp];
          b += 2 + visit(z, d + 1, top);
        }
        return b;
      }
      if (f) {
        if (sp == bound)
          throw 1;
        stack[sp++] = x;
        t = f;
        continue;
      }
      if (sp == begin && head_only)
        return 0;
      if (sp == begin)
        return 2 + visit(x, d + 1, top);
      if (--beta < 0 || top >= bound)
        throw 1;
      int arg = stack[sp - 1];
      if (good(t) && good(arg))
        throw 2;
      while (top > base && height[top - 1] > sp)
        --top;
      int pair = node(t, arg);
      for (int j = base; j < top; j++)
        if (eq(seen[j], pair))
          throw 3;
      height[top] = sp;
      seen[top++] = pair;
      --sp;
      t = sub(x, arg, 0);
      if (shrink) {
        t = small(t);
        for (int k = begin; k < sp; k++)
          stack[k] = small(stack[k]);
      }
    }
  }
  int check(U b, int n, int &size) {
    for (int mode = 0; mode < 2; mode++) {
      bits = b;
      at = n;
      pos = 65;
      sp = 0;
      work = 10000;
      beta = 200;
      shrink = mode;
      int t = read();
      assert(at == 0);
      try {
        int v = visit(t, 0, 0);
        // Beta contraction preserves the normal form, including its size.
        size = v;
        return 0;
      } catch (int code) {
        if (code != 1)
          return code + 4 * mode;
      }
    }
    return 1;
  }
};
#ifndef LAMBWEH_FILTER_LIBRARY
int main(int argc, char **argv) {
  bool head = argc == 3 && std::strcmp(argv[2], "--head") == 0;
  bool classified = argc == 3 && std::strcmp(argv[2], "--classified") == 0;
  if (argc != 2 && !head && !classified)
    return 1;
  int n = atoi(argv[1]);
  assert(n > 3 && n <= 55);
  std::vector<U> a;
  unsigned long long b;
  while (scanf("%llx", &b) == 1)
    a.push_back(b);
  U counts[9] = {};
  int largest = 0;
#pragma omp parallel reduction(+ : counts) reduction(max : largest)
  {
    Filter f;
    f.head_only = head;
#pragma omp for schedule(dynamic, 256)
    for (size_t i = 0; i < a.size(); i++) {
      int sz = 0, code = f.check(a[i], n, sz);
      if (!code)
        largest = std::max(largest, sz);
      counts[code]++;
      if (classified) {
#pragma omp critical
        printf("%llx %d\n", (unsigned long long)a[i], code);
      } else if (code == 1) {
#pragma omp critical
        printf("%llx\n", (unsigned long long)a[i]);
      }
    }
  }
  for (int i = 0; i < 9; i++)
    fprintf(stderr, "%d=%llu ", i, (unsigned long long)counts[i]);
  fprintf(stderr, "max=%d\n", largest);
}
#endif
