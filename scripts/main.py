import runpy
import sys
from collections.abc import Callable
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

SCRIPTS_DIR = Path(__file__).resolve().parent

if __name__ == "__main__":
    paths = (
        [SCRIPTS_DIR / arg for arg in sys.argv[1:]]
        if len(sys.argv) > 1
        else [
            path
            for folder in ("formula", "cask")
            for path in sorted((SCRIPTS_DIR / folder).glob("*.py"))
            if not path.name.startswith("_")
        ]
    )
    tasks: list[Callable[[], None]] = [
        runpy.run_path(str(path))["update"] for path in paths
    ]
    with ThreadPoolExecutor() as executor:
        futures = [executor.submit(task) for task in tasks]
        for future in futures:
            future.result()
