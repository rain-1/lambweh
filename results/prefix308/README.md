# Proposed extension of A361211

See [Lambweh note 308](../../reports/308-prefix.md) for the claim, proof and limits. The [proposed b-file](b361211.txt) gives the full list and [the new lines](extension.txt) isolate the additional entries. These are local files for review.

## Replay

From the repository root, use a C++17 compiler and Python 3.11 or later with the standard library. Run with assertions enabled. The last column of the final transcript gives one maximizing string, with a plus sign between the closed code and the data. Remove the plus to obtain the actual bits.

~~~sh
python3 -B witness308.py
bash replay308.sh 38 > pass.txt
python3 -B check308.py < pass.txt > check.txt
diff -u results/prefix308/pass38.txt pass.txt
diff -u results/prefix308/check38.txt check.txt
sed '1d' check.txt | awk '{print $1, $3}' > table.txt
diff -u results/prefix308/b361211.txt table.txt
~~~

The C++ pass emits incomplete cases marked with a question mark. The Python pass has to succeed before the final values can be used. The residual checker constructs proof obligations for any descendants of those incomplete cases that have not already been eliminated. The saved results include no timeout assumptions.
