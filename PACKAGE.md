# BBλ(42) holdout pilot · 16 December 2026

A review packet for the public [BBλ(42) sheet](https://docs.google.com/spreadsheets/d/1jZ6TK9m3xmXUlC69727T-8WwvhALcsp8FrK6DzgThtw/edit#gid=1544675322). This work used the sheet's two term columns and status column. The snapshot selected 113 of the 435 rows. No edits were made to the sheet. These are independent calculations submitted here for local review, with no claim of priority or acceptance.

Start with [the proof note](reports/10-bblambda.md) or [the results table](results/bb42_review.csv). The [snapshot and proof data](results/bb42.json) include the CSV digest and exact inputs. The 36 normalizing and 36 divergent results are separate from the previous WHNF census. The other 41 snapshot entries still need work. No BBλ value is claimed.

## Run locally

Use Python 3.10 or newer, with assertions enabled. No dependencies, network, or SMT solver are required. From the unzipped directory run

    python3 bb42.py 86 214 239
    python3 bb42.py
    python3 -m unittest test_bb42
    python3 review42.py > my_review.csv

For one additional term try `python3 bb42.py --term BITS`. This invokes only the size method. Failure is inconclusive. The largest review case by checking time is typically #406.

## How to read the CSV

In a spreadsheet, preserve the blc: and bits: prefixes to prevent digit loss. IDs match column A. The WHNF column is a separate diagnostic from a bounded run with a 128-step limit. A positive number there is a head cost. A cutoff leaves that run inconclusive. The full result column gives the proposed classification. The NF size is measured in bits, followed by the decimal length of that bit count. For #251 only the digit count is shown. Consult the JSON for bounds and a residue. Normal-order step counts appear only where both direct evaluators were run as part of the replay.

The packet includes the Python modules needed to reproduce the checks. The full project contains the earlier research notes referenced in note 10. No external sheet commentary is redistributed.
