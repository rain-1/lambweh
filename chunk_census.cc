// Read disjoint grammar prefixes from stdin. Delegate all suffixes and
// evaluation to the usual census. Run one process per independent chunk.
#define REPLAY
#include "census.cc"
#include <iostream>
#include <string>

struct Chunk : Machine {
  void prefix(int n, const std::string &word) {
    Frame frames[32];
    int h = 0, d = 0, holes = 1, i = 0;
    pos = 65;
    U code = 0;
    auto bit = [&]() {
      if (i >= int(word.size()) || (word[i] != '0' && word[i] != '1'))
        throw 1;
      int v = word[i++] - '0';
      code = 2 * code + v;
      return v;
    };
    if (word.size() > size_t(n))
      throw 1;
    while (i < int(word.size())) {
      if (!bit()) {
        if (bit()) {
          frames[h++] = {-1, d};
          ++holes;
        } else {
          frames[h++] = {0, d++};
        }
        continue;
      }
      int v = 0;
      while (bit())
        ++v;
      if (v >= d)
        throw 1;
      int t = var(v);
      while (h && frames[h - 1].f >= 0)
        t = node(frames[--h].f, t);
      --holes;
      if (!h) {
        if (i != n || holes)
          throw 1;
        run(t, code);
        return;
      }
      frames[h - 1].f = t;
      d = frames[h - 1].depth;
    }
    enumerate(n - i, d, h, holes, code, frames, *this);
  }
};

int main(int argc, char **argv) {
  if (argc != 2)
    return 1;
  int n = atoi(argv[1]);
  if (n < 4 || n > 55)
    return 1;
  Chunk m;
  std::string word;
  while (std::cin >> word)
    m.prefix(n, word);
  fprintf(stderr, "%llu %llu %d\n", (unsigned long long)m.total,
          (unsigned long long)m.hard, m.largest);
  return !m.total || fflush(stdout) || ferror(stdout);
}
