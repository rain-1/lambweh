"""Emit tiny Lean modules. All evidence is inside the definitions via include_str."""

from pathlib import Path


def emit():
    sizes = range(45)
    for n in sizes:
        Path(f"Part{n}.lean").write_text(f"""import Packets

namespace Scan
def data{n} : String := include_str "data/{n}.certs"

set_option maxHeartbeats 0 in
theorem part{n} : checked {n} data{n} = true := by native_decide
end Scan
""")


if __name__ == "__main__":
    emit()
