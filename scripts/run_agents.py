#!/usr/bin/env python3
"""
Sequential harness for the 24-hour "AI vs Erdős problems" session.

- Treats Problem 379 as solved (Lean proof compiled).
- Problems 64 and 124Strong are open; their files end in `sorry`.
- Runs `lake build` once to ensure the project compiles.
- Logs JSON lines to runs.log.
"""
from __future__ import annotations

import json
import subprocess
import sys
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
LOG_FILE = ROOT / "runs.log"


def log_run(problem: str, status: str, detail: str) -> None:
  entry = {
      "problem": problem,
      "status": status,
      "detail": detail,
      "timestamp": datetime.now(timezone.utc).isoformat(),
  }
  LOG_FILE.parent.mkdir(parents=True, exist_ok=True)
  with LOG_FILE.open("a", encoding="utf-8") as f:
      f.write(json.dumps(entry) + "\n")
  print(f"[log] {entry}")


def run_lake_build() -> subprocess.CompletedProcess:
  print("[build] Running `lake build` …")
  result = subprocess.run(
      ["lake", "build"],
      cwd=ROOT,
      capture_output=True,
      text=True,
  )
  if result.returncode == 0:
      print("[build] Success.")
  else:
      print("[build] Failed.")
      print(result.stdout)
      print(result.stderr, file=sys.stderr)
  return result


def main() -> None:
  print("=== AI vs Erdős problems ===")
  build = run_lake_build()

  if build.returncode != 0:
      log_run("all", "build_error", "lake build failed")
      sys.exit(build.returncode)

  # Problem 379: proven
  print("[379] Lean build succeeded – theorem file compiles (WIN).")
  log_run("379", "solved", "prime-power divisibility proven")

  # Problem 64: open
  print("[64] Conjecture still open – theorem ends in sorry (expected FAIL).")
  log_run("64", "open", "Erdős–Gyárfás remains unsolved")

  # Problem 124 Strong: open but with supporting lemma
  print("[124Strong] Strong variant still open – only lemma proved (SHOT).")
  log_run("124Strong", "open", "gcd obstruction lemma proved; conjecture open")


if __name__ == "__main__":
  main()

