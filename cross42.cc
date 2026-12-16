// Independent scan of all ranks in the exact-size grammar. A lazy closure
// machine counts normal forms without substitution. No divergence rules.
// On stdin supply the census.cc cutoff list to compare the coverage sets.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
using U = uint64_t;
constexpr int N = 42;
U counts[N + 1][N + 1];
struct Cell {
  int op, arg;
}; // -2 application, -1 binder, nonnegative index
struct Closure {
  int pc, env;
};
struct Binding {
  Closure arg;
  int next;
};
struct Test {
  Cell code[24];
  int end;
  U bits;
  void unrank(int n, int d, U k) {
    assert(k < counts[n][d]);
    int i = end++;
    if (n <= d + 1) {
      if (!k) {
        bits = (bits << n) + ((U(1) << n) - 2);
        code[i] = {n - 2, 0};
        return;
      }
      --k;
    }
    if (k < counts[n - 2][d + 1]) {
      bits <<= 2;
      code[i] = {-1, 0};
      unrank(n - 2, d + 1, k);
      return;
    }
    k -= counts[n - 2][d + 1];
    for (int m = 2; m <= n - 4; m++) {
      U right = counts[n - 2 - m][d], ways = counts[m][d] * right;
      if (k < ways) {
        bits = (bits << 2) + 1;
        unrank(m, d, k / right);
        code[i] = {-2, end};
        unrank(n - 2 - m, d, k % right);
        return;
      }
      k -= ways;
    }
    throw 1;
  }
  Closure stack[4096];
  Binding env[4096];
  int sp, bp, beta, work;
  int nf(Closure t, int d) {
    int floor = sp;
    for (;;) {
      if (++work > 100000 || bp >= 4095 || sp >= 4095)
        return -1;
      if (t.pc < 0) {
        int size = d + t.pc + 2; // level l represented by -1-l
        assert(size >= 2);
        while (sp > floor) {
          int a = nf(stack[--sp], d);
          if (a < 0)
            return -1;
          size += a + 2;
        }
        return size;
      }
      auto [op, arg] = code[t.pc];
      if (op >= 0) {
        int e = t.env;
        for (int j = 0; j < op; j++)
          e = env[e].next;
        t = env[e].arg;
      } else if (op == -2) {
        stack[sp++] = {arg, t.env};
        t.pc++;
      } else if (sp > floor) {
        if (++beta > 128)
          return -1;
        env[bp] = {stack[--sp], t.env};
        t = {t.pc + 1, bp++};
      } else {
        env[bp] = {{-1 - d, 0}, t.env};
        int r = nf({t.pc + 1, bp++}, d + 1);
        return r < 0 ? -1 : r + 2;
      }
    }
  }
};
int main() {
  for (int n = 2; n <= N; n++)
    for (int d = 0; d <= N - n; d++) {
      counts[n][d] = (n <= d + 1) + counts[n - 2][d + 1];
      for (int i = 2; i <= n - 4; i++)
        counts[n][d] += counts[i][d] * counts[n - 2 - i][d];
    }
  U total = counts[N][0];
  assert(total == 452574468);
  std::vector<U> residual;
  unsigned long long b;
  while (scanf("%llx", &b) == 1)
    residual.push_back(b);
  std::sort(residual.begin(), residual.end());
  assert(residual.size() == 1721116);
  U hard = 0, outside = 0;
  int maximum = 0;
#pragma omp parallel reduction(+ : hard, outside) reduction(max : maximum)
  {
    Test t;
#pragma omp for schedule(dynamic, 10000)
    for (U k = 0; k < total; k++) {
      t.bits = t.end = 0;
      t.unrank(N, 0, k);
      t.sp = t.bp = t.beta = t.work = 0;
      int s = t.nf({0, 0}, 0);
      if (s < 0) {
        ++hard;
        if (!std::binary_search(residual.begin(), residual.end(), t.bits))
          ++outside;
      } else {
        maximum = std::max(maximum, s);
        if (s > 7784)
#pragma omp critical(large)
        {
          if (s > 7784)
            printf("%llx %d\n", (unsigned long long)t.bits, s);
        }
      }
    }
  }
  fprintf(stderr,
          "independent total=%llu cutoff=%llu outside=%llu maximum=%d\n",
          (unsigned long long)total, (unsigned long long)hard,
          (unsigned long long)outside, maximum);
  return outside ? 1 : 0;
}
