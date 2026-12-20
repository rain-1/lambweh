// Convert the older Church Growth CSVs into arrays in BLC enumeration order.
// Compile with -O3 -std=c++17 -lz. Build only, not needed by readers.
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <stdexcept>
#include <string>
#include <vector>
#include <zlib.h>

using namespace std;
using Id = uint16_t;
static uint64_t count_at[40][40], offset[40][40][40];
static vector<Id> labels[39], records[38];
static map<string, Id> ids;
static vector<bool> numerical{false};

void require(bool ok) {
  if (!ok)
    throw runtime_error("invalid Church archive, rank or output");
}

void init() {
  for (int n = 2; n <= 38; n++) {
    for (int k = 0; k + n / 2 <= 38; k++) {
      auto &s = count_at[n][k];
      s = (n <= k + 1) + count_at[n - 2][k + 1];
      for (int a = 2; a <= n - 4; a++) {
        offset[n][k][a] = s;
        s += count_at[a][k] * count_at[n - 2 - a][k];
      }
    }
    labels[n].resize(count_at[n][0]);
    if (n <= 37)
      records[n].resize(count_at[n][0]);
  }
}

// The top bit of a variable length is always one, so scanning it also
// counts its index. The rank within the variable alternative is zero.
uint64_t rank_term(const char *&p, int k) {
  const char *start = p;
  if (*p == '1') {
    while (*p == '1')
      p++;
    require(*p++ == '0' && p - start <= k + 1);
    return 0;
  }
  require(*p++ == '0');
  if (*p == '0') {
    p++;
    auto v = rank_term(p, k + 1);
    return v + (p - start <= k + 1);
  }
  require(*p++ == '1');
  auto x = rank_term(p, k);
  int a = p - start - 2;
  auto y = rank_term(p, k);
  int n = p - start;
  require(n <= 38 && k <= 38);
  return offset[n][k][a] + x * count_at[n - 2 - a][k] + y;
}

void read(const string &path, int source) {
  gzFile f = gzopen(path.c_str(), "rb");
  if (!f)
    throw runtime_error(path);
  char line[2048];
  require(gzgets(f, line, sizeof line));
  while (gzgets(f, line, sizeof line)) {
    const char *p = line;
    auto r = rank_term(p, 0);
    int n = p - line;
    require(n >= 4 && n <= 38 && *p++ == ',' && r < labels[n].size());
    string s(p);
    s.erase(s.find_last_not_of("\r\n") + 1);
    auto &v = labels[n][r];
    if (!source) {
      require(n <= 37 && v && numerical.at(v) && !records[n][r]);
      unsigned long record = stoul(s);
      require(record > 0 && record <= 65535);
      records[n][r] = record;
    } else {
      require(!v && (source == 32   ? n <= 32
                     : source == 34 ? (n == 33 || n == 34)
                                    : n == source));
      if (source == 32)
        s.erase(s.rfind(',')); // old law IDs differ from record IDs
      auto it = ids.emplace(s, ids.size() + 1);
      require(ids.size() < 65536);
      v = it.first->second;
      if (it.second)
        numerical.push_back(
            (source == 32 ? s.substr(s.find(',') + 1) : s).find("yes,") == 0);
    }
  }
  require(gzeof(f) && gzclose(f) == Z_OK);
}

void save(const string &name, const vector<Id> &v) {
  ofstream out(name, ios::binary);
  for (auto x : v) {
    out.put(x & 255);
    out.put(x >> 8);
  }
  out.close();
  require(bool(out));
}
int main(int argc, char **argv) {
  require(argc == 3);
  string root = string(argv[1]) + "/results/", out = string(argv[2]) + "/";
  init();
  read(root + "32/programs.csv.gz", 32);
  for (int n = 34; n <= 37; n++)
    read(root + to_string(n) + "/strict.csv.gz", n);
  for (int i : {1, 2})
    read(root + "38/strict-" + to_string(i) + ".csv.gz", 38);
  read(root + "records37/members.csv.gz", 0);
  ofstream table(out + "ids.csv");
  for (auto &kv : ids)
    table << kv.second << "," << kv.first << "\n";
  table.close();
  require(bool(table));
  for (int n = 4; n <= 38; n++) {
    for (size_t r = 0; r < labels[n].size(); r++) {
      auto v = labels[n][r];
      require(v && (n == 38 || bool(records[n][r]) == numerical.at(v)));
    }
    save(out + "s" + to_string(n), labels[n]);
    if (n <= 37)
      save(out + "r" + to_string(n), records[n]);
  }
}
