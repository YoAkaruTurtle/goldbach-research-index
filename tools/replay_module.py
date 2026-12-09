"""Replay a previously compiled Lean module with the current pinned search path."""
import argparse
import re
import subprocess
import tempfile
from pathlib import Path

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("module")
    parser.add_argument("--lean", default="lean")
    args = parser.parse_args()
    if not re.fullmatch(r"[A-Za-z_][A-Za-z0-9_']*(?:\.[A-Za-z_][A-Za-z0-9_']*)*", args.module):
        parser.error("expected a dotted Lean module name using ordinary identifiers")
    with tempfile.TemporaryDirectory() as tmp:
        source = Path(tmp) / "Replay.lean"
        source.write_text("import LeanChecker\n\n#eval do\n"
                          "  Lean.initSearchPath (← Lean.findSysroot)\n"
                          f"  replayFromImports `{args.module}\n"
                          f'  IO.println "Replayed {args.module}"\n', encoding="utf8")
        subprocess.run([args.lean, str(source)], check=True)

if __name__ == "__main__":
    main()
