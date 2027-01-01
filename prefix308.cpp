// BB lambda 2. g++ -O3 -std=c++17 prefix308.cpp -o prefix308
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <string>
using namespace std;
using U = uint64_t;
struct Node {
  int l, r, free;
};
constexpr int END = 0, V = 1, BASE = 66, CAP = 30000;
Node t[CAP];
int top = BASE, limit, fuel;
enum Status { NEED, DEAD, UNKNOWN };
int lam(int a) {
  if (top == CAP)
    throw UNKNOWN;
  t[top] = {a, 0, max(t[a].free - 1, 0)};
  return top++;
}
// Node 0 denotes the end of the data. A right field of zero marks a lambda,
// so store the right operand as its arena index plus one.
int app(int a, int b) {
  if (top == CAP)
    throw UNKNOWN;
  t[top] = {a, b + 1, max(t[a].free, t[b].free)};
  return top++;
}
int change(int a, int pos, int arg, int shift, int depth = 0) {
  // shift >= 0 means lift. Otherwise substitute for index pos.
  if (t[a].free <= pos)
    return a;
  if (--fuel < 0 || depth > 800)
    throw UNKNOWN;
  if (a < BASE) {
    if (shift >= 0) {
      if (a + shift >= BASE)
        throw UNKNOWN;
      return a + shift;
    }
    return a > V + pos ? a - 1 : change(arg, 0, 0, pos);
  }
  auto [x, y, f] = t[a];
  if (!y)
    return lam(change(x, pos + 1, arg, shift, depth + 1));
  int l = change(x, pos, arg, shift, depth + 1),
      r = change(y - 1, pos, arg, shift, depth + 1);
  return app(l, r);
}
bool equalTerm(int a, int b, int depth = 0) {
  if (a == b)
    return true;
  if (a < BASE || b < BASE || bool(t[a].r) != bool(t[b].r))
    return false;
  if (--fuel < 0 || depth > 800)
    throw UNKNOWN;
  return equalTerm(t[a].l, t[b].l, depth + 1) &&
         (!t[a].r || equalTerm(t[a].r - 1, t[b].r - 1, depth + 1));
}
// A productive expression, with its local variables replaced by productive
// expressions, can always supply another binary application. See note 308.
bool good(int a, int dep = 0) {
  if (--fuel < 0 || dep > 800)
    throw UNKNOWN;
  if (a < BASE)
    return a != END && a - V < dep;
  int x = t[a].l, y = t[a].r;
  if (y)
    return good(x, dep) && good(y - 1, dep);
  if (x < BASE || !t[x].r)
    return false;
  while (t[x].l >= BASE && t[t[x].l].r)
    x = t[x].l;
  return good(x, dep + 1);
}
bool shrink;
int sweep(int a, int d = 0) {
  if (a < BASE)
    return a;
  if (--fuel < 0 || d > 800)
    throw UNKNOWN;
  int x = sweep(t[a].l, d + 1);
  if (!t[a].r)
    return x == t[a].l ? a : lam(x);
  int y = sweep(t[a].r - 1, d + 1);
  if (x >= BASE && !t[x].r)
    return change(t[x].l, 0, y, -1);
  return x == t[a].l && y == t[a].r - 1 ? a : app(x, y);
}
int stk[CAP], trf[CAP], tra[CAP], height[CAP], ns, nt, path[805];
// Normalize the whole subtree x. Stack entries below start belong to a
// surrounding readback. Compare the head pairs only within this spine.
int normal(int x, int depth) {
  if (depth > 800)
    throw UNKNOWN;
  int start = ns, begin = nt, cost = 0;
  for (int j = depth - 1; j >= 0; j--)
    if (equalTerm(x, path[j]))
      throw DEAD;
  path[depth] = x;
  for (;;) {
    if (--fuel < 0 || ns == CAP || nt == CAP)
      throw UNKNOWN;
    if (x == END)
      throw ns == start ? DEAD : NEED;
    if (x < BASE) {
      cost += x - V + 2;
      while (ns > start) {
        int a = stk[--ns];
        cost += 2 + normal(a, depth + 1);
      }
      nt = begin;
      return cost;
    }
    if (t[x].r) {
      stk[ns++] = t[x].r - 1;
      x = t[x].l;
    } else if (ns > start) {
      int a = stk[ns - 1];
      if (good(x) && good(a))
        throw DEAD;
      // A smaller height means the old suffix is no longer untouched.
      while (nt > begin && height[nt - 1] > ns)
        --nt;
      for (int j = nt - 1; j >= begin; j--)
        if (equalTerm(trf[j], x) && equalTerm(tra[j], a))
          throw DEAD;
      height[nt] = ns;
      trf[nt] = x;
      tra[nt++] = a;
      --ns;
      x = change(t[x].l, 0, a, -1);
      if (shrink) {
        x = sweep(x);
        for (int j = start; j < ns; j++)
          stk[j] = sweep(stk[j]);
      }
    } else {
      // A fresh neutral variable. Do not compare across this binder.
      int c = 2 + normal(t[x].l, depth + 1);
      nt = begin;
      return c;
    }
  }
}
U sources[64], hits[64], best[64], dead[64], need[64], opens[64];
string wit[64];
int bo[2], p;
string code(int x) {
  if (x < BASE)
    return string(x, '1') + "0";
  if (!t[x].r)
    return "00" + code(t[x].l);
  return "01" + code(t[x].l) + code(t[x].r - 1);
}
// A visit represents a whole subtree of data suffixes. UNKNOWN transfers
// that entire obligation, including all its continuations, to check308.py.
void visit(int size, int bits, int data, U value) {
  int save = top, score = 0;
  try {
    ns = nt = 0;
    fuel = 3000;
    shrink = false;
    try {
      score = normal(app(p, data), 0);
    } catch (Status first) {
      if (first != UNKNOWN)
        throw;
      top = save;
      ns = nt = 0;
      fuel = 150000;
      shrink = true;
      score = normal(sweep(app(p, data)), 0);
    }
    ++hits[size + bits];
    if (U(score) > best[size + bits]) {
      best[size + bits] = score;
      string tail;
      for (int i = bits - 1; i >= 0; i--)
        tail += char('0' + ((value >> i) & 1));
      wit[size + bits] = code(p) + "+" + tail;
    }
  } catch (Status s) {
    top = save;
    if (s == DEAD)
      ++dead[size + bits];
    if (s == UNKNOWN) {
      ++opens[size + bits];
      cout << "? " << size << " " << code(p) << " " << bits << " " << value
           << "\n";
    }
    if (s == NEED) {
      ++need[size + bits];
      if (size + bits < limit)
        for (int b = 0; b < 2; b++) {
          int tail = END;
          U v = value * 2 + b;
          for (int j = 0; j <= bits; j++)
            tail = lam(app(app(V, bo[(v >> j) & 1]), tail));
          visit(size, bits + 1, tail, v);
          top = save;
        }
    }
  }
  top = save;
}
using Out = function<void(int)>;
void gen(int n, int d, const Out &fn) {
  if (n < 2)
    return;
  int save = top;
  if (n <= d + 1)
    fn(V + n - 2);
  if (!d && n < 4)
    return;
  if (n >= 4)
    gen(n - 2, d + 1, [&](int a) {
      int h = top;
      fn(lam(a));
      top = h;
    });
  for (int k = (d ? 2 : 4); k <= n - (d ? 4 : 6); k++)
    gen(k, d, [&](int a) {
      gen(n - k - 2, d, [&](int b) {
        int h = top;
        fn(app(a, b));
        top = h;
      });
    });
  top = save;
}
int main(int argc, char **argv) {
  limit = argc > 1 ? stoi(argv[1]) : 38;
  assert(1 <= limit && limit < 63);
  for (int i = V; i < BASE; i++)
    t[i].free = i;
  bo[0] = lam(lam(V + 1));
  bo[1] = lam(lam(V));
  for (int n = 1; n <= limit; n++) {
    gen(n, 0, [&](int a) {
      ++sources[n];
      p = a;
      visit(n, 0, END, 0);
    });
    cout << n << " " << sources[n] << " " << hits[n] << " " << dead[n] << " "
         << need[n] << " " << opens[n] << " " << best[n] << " "
         << (wit[n].empty() ? "-" : wit[n]) << endl;
  }
}
