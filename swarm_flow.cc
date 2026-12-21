// Add a compositional bit to projected environments. See note 143.
#define LAZY_FLOW_LIBRARY
#include "lazy_flow.cc"

struct Coloured : Flow {
  int app, lam;
  Coloured(const Term &t, bool full, int limit, int code)
      : Flow(t, full, !(code & 256), 0, limit, 1 + (code >> 10), (code >> 9) & 1),
        app(code & 15), lam((code >> 4) & 15) {}

  // Bit vectors of labels for all free variables. Restrict captures by syntax.
  std::unordered_map<U,int> labels;
  int colour(int x, U bits) {
    auto [f, a] = term.code[x];
    if (f < 0)
      return (bits >> a) & 1;
    U key = (bits << 6) | x;
    auto it = labels.find(key);
    if (it != labels.end())
      return it->second;
    if (labels.size() > 4096)
      throw Limit{};
    int i, j;
    if (f > 0) {
      i = colour(f, bits);
      j = colour(a, bits);
    } else {
      i = colour(a, bits << 1);
      j = colour(a, (bits << 1) | 1);
    }
    int value = ((f ? app : lam) >> (2*i+j)) & 1;
    labels.emplace(key, value);
    return value;
  }

  int suspended(int x, int env, int binder) override {
    U bits = 0;
    for (int i = 0, e = env; e; e = envs[e].second, ++i)
      bits |= ((cells[envs[e].first].history >> 22) & 1) << i;
    U label = (U(colour(x, bits)) << 22) | (U(x) << 16) | project(env, depth - 1);
    return site(0, policy ? binder : 0, label);
  }
};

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
    for (int j = 3; j < argc; ++j) {
      int code = std::stoi(argv[j]);
      if (code < 0 || code >= 9216)
        return 1;
      try {
        Coloured proof(t, full, budget, code);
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
