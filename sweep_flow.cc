// Bounded version of flow.py / nf_flow.py. See also lazy_flow.cc.
// Read reduced binary goals, one per line. A full goal is closed with an
// extra binder, exactly as in tactics.analyze. No negative verdict on cutoff.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>
#include <tuple>
#include <unordered_map>
#include <vector>

using U = uint64_t;
struct Limit {};
struct Term {
  // Postorder syntax. A variable has f < 0 and index x. A lambda has f = 0.
  struct Node {
    int f, x;
  };
  std::vector<Node> code{{0, 0}};
  size_t cursor = 0;
  int parse(const std::string &b, int depth = 0) {
    auto bit = [&]() {
      char c = b.at(cursor++);
      if (c != '0' && c != '1')
        throw std::invalid_argument("digit");
      return c == '1';
    };
    if (bit()) {
      int i = 0;
      while (bit())
        ++i;
      if (i >= depth)
        throw std::invalid_argument("scope");
      code.push_back({-1, i});
    } else {
      bool app = bit();
      int f = app ? parse(b, depth) : 0;
      int x = parse(b, depth + !app);
      code.push_back({f, x});
    }
    return int(code.size()) - 1;
  }
};

struct Flow {
  // 0 is the fresh address and also the distinguished neutral value.
  // Non-neutral values name a lambda site at empty history.
  struct Cell {
    int node, env;
    U history;
    bool active = false, need = false, normal = false;
    std::vector<int> values, edges, callers, follow, suspensions;
    Cell(int n, int e, U h) : node(n), env(e), history(h) {}
  };
  struct Action {
    int op, i, v;
  };
  enum { OPEN, NEED, VALUE, NORMAL };
  const Term &term;
  bool full, forward, checking = false;
  int budget;
  U mask;
  std::vector<Cell> cells;
  std::vector<std::pair<int, int>> envs{{0, 0}};
  std::unordered_map<U, int> ids, cons;
  std::vector<Action> pending;
  // With positive depth, allocate by the suspended operand's environment.
  int depth, policy;
  std::unordered_map<U, int> projections;
  std::vector<std::tuple<int, int, int>> bindings;

  Flow(const Term &t, bool nf, bool pass, int k, int limit, int d = 0,
       int p = 0)
      : term(t), full(nf), forward(pass), budget(limit),
        mask((U(1) << (6 * k)) - 1), depth(d), policy(p) {
    // All cell references remain stable. New sites are rejected at the cap.
    cells.reserve(16384);
    cells.emplace_back(0, 0, 0);
    cells[0].values.push_back(0);
  }
  static void require(bool b) {
    if (!b)
      throw std::logic_error("flow closure");
  }
  int site(int node, int e, U h) {
    // node 0 with e=f denotes an abstract address, separate from syntax.
    require(node >= 0 && node < 63 && e >= 0 && e < 65536 &&
            (depth ? h < (U(1) << 42) : h <= mask));
    U key = (h << 22) | (U(e) << 6) | node;
    auto it = ids.find(key);
    if (it != ids.end())
      return it->second;
    require(!checking);
    if (cells.size() >= 16384)
      throw Limit{};
    int id = int(cells.size());
    cells.emplace_back(node, e, h);
    ids.emplace(key, id);
    return id;
  }
  int push(int a, int tail) {
    U key = U(a) << 16 | tail;
    auto it = cons.find(key);
    if (it != cons.end())
      return it->second;
    require(!checking);
    if (envs.size() >= 65536)
      throw Limit{};
    int id = int(envs.size());
    envs.emplace_back(a, tail);
    cons.emplace(key, id);
    return id;
  }
  int address(int e, int x) const {
    while (x--)
      e = envs[e].second;
    require(e != 0);
    return envs[e].first;
  }
  static bool has(const std::vector<int> &xs, int v) {
    return std::find(xs.begin(), xs.end(), v) != xs.end();
  }
  void send(int op, int i, int v = 0) {
    auto &c = cells[i];
    if ((op == OPEN && c.active) || (op == NEED && c.need) ||
        (op == NORMAL && c.normal) || (op == VALUE && has(c.values, v)))
      return;
    require(!checking);
    if (--budget < 0)
      throw Limit{};
    pending.push_back({op, i, v});
  }
  void link(int src, int dst) {
    auto &s = cells[src];
    if (s.node || (depth && src))
      send(OPEN, src);
    if (!checking) {
      if (has(s.edges, dst))
        return;
      s.edges.push_back(dst);
    }
    for (int v : s.values)
      send(VALUE, dst, v);
  }
  void implies(int src, int dst, bool as_value) {
    send(NEED, src);
    int target = as_value ? -dst : dst;
    if (!checking)
      cells[src].follow.push_back(target);
    if (cells[src].normal)
      send(as_value ? VALUE : NORMAL, dst);
  }
  void quote(int i, int v) {
    if (!v) {
      send(NORMAL, i);
      return;
    }
    auto &fn = cells[v];
    int body = term.code[fn.node].x;
    implies(site(body, push(0, fn.env), 63 & mask), i, false);
  }
  int project(int e, int d) {
    if (!e || !d)
      return 0;
    U key = (U(e) << 8) | d;
    auto it = projections.find(key);
    if (it != projections.end())
      return it->second;
    auto [a, tail] = envs[e];
    if (a) {
      auto &b = cells[a];
      require(!b.node);
      a = site(0, b.env,
               (b.history & ~U(65535)) | project(b.history & 65535, d - 1));
    }
    int result = push(a, project(tail, d));
    projections.emplace(key, result);
    return result;
  }
  virtual int suspended(int x, int env, int binder) {
    U label = (U(x) << 16) | project(env, depth - 1);
    return site(0, policy ? binder : 0, label);
  }
  void call(int i, int v) {
    auto &s = cells[i];
    int x = term.code[s.node].x;
    int arg = site(x, s.env, s.history);
    if (!v) {
      require(full);
      implies(arg, i, true);
      return;
    }
    auto &fn = cells[v];
    U suffix = ((s.history << 6) | s.node) & mask;
    auto operand = term.code[x];
    int a;
    if (depth && forward && operand.f < 0) {
      a = address(s.env, operand.x);
    } else if (depth) {
      a = suspended(x, s.env, fn.node);
      if (cells[a].active)
        link(arg, a);
      else if (!checking)
        cells[a].suspensions.push_back(arg);
    } else {
      a = forward && operand.f < 0 ? address(s.env, operand.x)
                                   : site(0, fn.node, suffix);
      link(arg, a);
    }
    if (depth && checking)
      bindings.emplace_back(i, v, a);
    link(site(term.code[fn.node].x, push(a, fn.env), suffix), i);
  }
  void open(int i) {
    auto &s = cells[i];
    if (!s.node) {
      // The final check reconstructs these inclusions at the binding sites.
      require(depth && i);
      if (!checking)
        for (int arg : s.suspensions)
          link(arg, i);
      return;
    }
    auto [f, x] = term.code[s.node];
    if (f < 0)
      link(address(s.env, x), i);
    else if (!f)
      send(VALUE, i, site(s.node, s.env, 0));
    else {
      int op = site(f, s.env, s.history);
      send(OPEN, op);
      if (!checking)
        cells[op].callers.push_back(i);
      for (int v : cells[op].values)
        call(i, v);
    }
  }
  bool prove(int root) {
    int r = site(root, 0, 0);
    send(full ? NEED : OPEN, r);
    while (!pending.empty()) {
      auto [op, i, v] = pending.back();
      pending.pop_back();
      auto &s = cells[i];
      if (op == OPEN && !s.active) {
        s.active = true;
        open(i);
      } else if (op == NEED && !s.need) {
        s.need = true;
        send(OPEN, i);
        for (int w : s.values)
          quote(i, w);
      } else if (op == VALUE && !has(s.values, v)) {
        s.values.push_back(v);
        for (int dst : s.edges)
          send(VALUE, dst, v);
        for (int caller : s.callers)
          call(caller, v);
        if (s.need)
          quote(i, v);
      } else if (op == NORMAL && !s.normal) {
        s.normal = true;
        for (int dst : s.follow)
          send(dst < 0 ? VALUE : NORMAL, std::abs(dst));
      }
      if (full ? cells[r].normal : !cells[r].values.empty())
        return false;
    }
    // Forget the dependency graph. Check every required inclusion directly
    // against the final sets. Missing sites, values or demands are errors.
    checking = true;
    send(OPEN, r);
    if (full)
      send(NEED, r);
    for (size_t i = 1; i < cells.size(); ++i) {
      auto &s = cells[i];
      if (s.active)
        open(i);
      if (s.need) {
        send(OPEN, i);
        for (int v : s.values)
          quote(i, v);
      }
    }
    return true;
  }
};

#ifndef SWEEP_FLOW_LIBRARY
int main(int argc, char **argv) {
  if (argc != 2)
    return 1;
  bool full = std::string(argv[1]) == "full";
  if (!full && std::string(argv[1]) != "head")
    return 1;
  std::string bits;
  while (std::cin >> bits) {
    std::string b = full ? "00" + bits : bits;
    if (b.size() > 60)
      return 1;
    Term t;
    int root = t.parse(b);
    if (t.cursor != b.size())
      return 1;
    int result = -1;
    for (int k = 0; k <= 5 && result < 0; ++k)
      for (int m : {1, 0}) {
        try {
          if (Flow(t, full, m, k, k < 2 ? 2000 : 3500).prove(root)) {
            result = 2 * k + m;
            break;
          }
        } catch (Limit) {
        }
      }
    std::cout << bits << " " << result << "\n";
  }
  return !std::cin.eof() || !std::cout.flush();
}
#endif
