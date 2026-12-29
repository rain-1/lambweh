"""Optional 15 ms per-source pilot on the local note 173 frontier, minus 45-B."""
import csv
import multiprocessing as mp
from pathlib import Path
import signal
import sys

from blc import parse
from normal_size import Limit
from weighted_size import weighted

A44 = "01000110100001100110000111000000111100111010"
B45 = "010001101000010110000001111001111000111000110"


def inputs():
    yield A44
    for n in range(45, 51):
        with (Path(__file__).parent / "results" / "rankings" / f"remaining{n}.csv").open() as f:
            for row in csv.DictReader(f):
                if row["full"] == "unknown" and row["input"] != B45:
                    yield row["input"]


def timeout(*unused):
    raise Limit


def check(bits):
    signal.signal(signal.SIGPROF, timeout)
    sys.setrecursionlimit(4000)
    t = parse(bits)
    try:
        try:
            signal.setitimer(signal.ITIMER_PROF, 0.015)
            return weighted(t)
        finally:
            signal.setitimer(signal.ITIMER_PROF, 0)
    except (Limit, RecursionError):
        return None


if __name__ == "__main__":
    jobs = list(dict.fromkeys(inputs()))
    with mp.Pool(4, maxtasksperchild=100) as pool:
        hits = 0
        for b, ans in zip(jobs, pool.imap(check, jobs, chunksize=6)):
            if ans:
                print(b, ans, flush=True)
                hits += 1
        print(len(jobs), "inputs,", hits, "candidate halts")
