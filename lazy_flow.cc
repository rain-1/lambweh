// Lazy flow. The syntax and proof obligations are shared with sweep_flow.
#define SWEEP_FLOW_LIBRARY
#include "sweep_flow.cc"

void emit(const Flow &f) {
  for (size_t i = 1; i < f.cells.size(); ++i) {
    const auto &s = f.cells[i];
    if (!s.active)
      continue;
    std::cout << " " << i << " " << s.node << " " << (s.need + 2 * s.normal);
    if (s.node)
      for (int e = s.env; e; e = f.envs[e].second)
        std::cout << " " << f.envs[e].first;
    std::cout << " -1";
    for (int v : s.values)
      std::cout << " " << v;
    std::cout << " -1";
  }
  std::cout << " -1";
  for (auto [i, v, a] : f.bindings)
    std::cout << " " << i << " " << v << " " << a;
}

#ifndef LAZY_FLOW_LIBRARY
int main(int argc, char **argv) {
  if (argc < 4)
    return 1;
  bool full = std::string(argv[1]) == "full";
  if (!full && std::string(argv[1]) != "head")
    return 1;
  int budget = std::stoi(argv[2]);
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
    for (int j = 3; j < argc; j++) {
      int code = std::stoi(argv[j]);
      int d = code % 10, p = code / 10;
      if (d < 1 || d > 9 || p < 0 || p > 3)
        return 1;
      try {
        Flow proof(t, full, p < 2, 0, budget, d, p % 2);
        if (proof.prove(root)) {
          result = code;
          std::cout << bits << " " << result;
          emit(proof);
          break;
        }
      } catch (Limit) {
      }
    }
    if (result < 0)
      std::cout << bits << " -1";
    std::cout << "\n";
  }
  return !std::cin.eof() || !std::cout.flush();
}
#endif
