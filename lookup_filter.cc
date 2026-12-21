// Run both existing filter modes on exactly the same residual input.
#define LAMBWEH_FILTER_LIBRARY
#include "filter.cc"
int main(int argc, char **argv) {
  if (argc != 2)
    return 1;
  int n = atoi(argv[1]);
  if (n < 42 || n > 48)
    return 1;
  unsigned long long b;
  std::vector<U> terms;
  while (scanf("%llx", &b) == 1)
    terms.push_back(b);
  std::vector<int> codes(terms.size());
#pragma omp parallel
  {
    Filter f;
#pragma omp for schedule(dynamic, 256)
    for (size_t i = 0; i < terms.size(); i++) {
      int size = 0;
      f.head_only = true;
      int h = f.check(terms[i], n, size);
      f.head_only = false;
      int v = f.check(terms[i], n, size);
      codes[i] = 10 * h + v;
    }
  }
  for (size_t i = 0; i < terms.size(); i++)
    printf("%llx %d %d\n", (unsigned long long)terms[i], codes[i] / 10,
           codes[i] % 10);
}
