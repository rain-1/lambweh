// Rerun the bounded census on a single input. See note 142.
#define LAMBWEH_FILTER_LIBRARY
#include "filter.cc"

// The Python caller validates closed BLC first. Return 0 on success and a
// negative code on malformed input. -1 counters mean no direct measurement.
extern "C" int lookup50(U bits, int n, int *out) {
  if (n < 45 || n > 50 || bits >> n)
    return -1;
  Filter f;
  f.bits = bits;
  f.at = n;
  f.pos = 65;
  int root;
  try {
    root = f.read();
  } catch (int) {
    return -2;
  }
  if (f.at || f.ns[root].need)
    return -3;
  f.sp = 0;
  f.work = 4096;
  f.beta = 128;
  out[0] = out[1] = -1;
  out[2] = out[3] = out[4] = -1;
  try {
    out[4] = f.nf(root);
    out[3] = 128 - f.beta;
  } catch (int) {
    int size = 0;
    out[1] = f.check(bits, n, size);
    if (!out[1]) {
      out[4] = size;
      if (!f.shrink)
        out[3] = 200 - f.beta;
    }
  }
  int unused = 0;
  f.head_only = true;
  int head = f.check(bits, n, unused);
  if (!head && !f.shrink)
    out[2] = 200 - f.beta;
  // If the census completed then no filter ledger is needed for either
  // mode. The extra head run in this branch serves only as a counter.
  if (out[1] >= 0)
    out[0] = head;
  else if (head != 0 && head != 1)
    return -4;
  return 0;
}
