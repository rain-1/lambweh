"""Independent compressed pages with a small resident directory."""

import json
import os
import struct
import tempfile
import zlib
from contextlib import contextmanager
from pathlib import Path

MAGIC = b"BLC01"
END = struct.Struct("<Q5s")
BLOCK = 16384


@contextmanager
def write_pages(path, meta):
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    offsets = [0]
    with tempfile.NamedTemporaryFile(dir=path.parent, delete=False) as f:
        try:

            def add(chunk):
                f.write(zlib.compress(chunk, 3))
                offsets.append(f.tell())

            yield add
            index = zlib.compress(
                json.dumps([offsets, meta], separators=(",", ":")).encode()
            )
            f.write(index)
            f.write(END.pack(len(index), MAGIC))
            f.close()
            os.replace(f.name, path)
        finally:
            Path(f.name).unlink(missing_ok=True)


class Pages:
    def __init__(self, path, kind):
        import mmap
        from functools import lru_cache

        with open(path, "rb") as f:
            self.data = mmap.mmap(f.fileno(), 0, access=mmap.ACCESS_READ)
        try:
            length, magic = END.unpack(self.data[-END.size :])
            if magic != MAGIC:
                raise ValueError("not a BLC index")
            start = len(self.data) - END.size - length
            self.offsets, self.meta = json.loads(
                zlib.decompress(self.data[start : -END.size])
            )
            if self.offsets[-1] != start or self.meta["kind"] != kind:
                raise ValueError("wrong directory")
        except Exception:
            self.data.close()
            raise
        self.page = lru_cache(128)(self._page)

    def _page(self, i):
        start, end = self.offsets[i : i + 2]
        return zlib.decompress(self.data[start:end])

    def close(self):
        self.page.cache_clear()
        self.data.close()
