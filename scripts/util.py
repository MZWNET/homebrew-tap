import hashlib
import os
import re
import shutil
import subprocess
import time
from collections.abc import Callable
from pathlib import Path
from typing import Any

import requests

REPO_ROOT = Path(__file__).resolve().parent.parent
token: str | None = os.environ.get("GITHUB_TOKEN")
headers: dict[str, str] = {"Authorization": f"Bearer {token}"} if token else {}


def update_util(name: str, **kwargs: str) -> None:
    file_path = REPO_ROOT / f"{name}.rb"
    with open(file_path, "r") as file:
        content: str = file.read()
    for key, value in kwargs.items():
        rb_key = "version" if key == "ver" else key
        content = re.sub(
            rf'(^[ \t]*{rb_key}[ \t]+)"[^"]*"',
            rf'\1"{value}"',
            content,
            flags=re.MULTILINE,
        )
    with open(file_path, "w") as file:
        file.write(content)


def retry_util[T](func: Callable[[], T]) -> T:
    for _ in range(3):
        try:
            return func()
        except Exception:  # noqa: BLE001 - retry arbitrary callables by design
            time.sleep(5)
    raise RuntimeError("Reached maximum number of retries")


def compare_version_util(left: str, right: str) -> int:
    def version_parts(version: str) -> tuple[list[int], str]:
        result = re.match(r"^(\d+(?:\.\d+)*)(.*)$", version)
        if not result:
            raise ValueError(f"Failed to parse version: {version}")
        return [int(part) for part in result.group(1).split(".")], result.group(2)

    left_parts, left_suffix = version_parts(left)
    right_parts, right_suffix = version_parts(right)
    max_length = max(len(left_parts), len(right_parts))
    left_parts.extend([0] * (max_length - len(left_parts)))
    right_parts.extend([0] * (max_length - len(right_parts)))
    if left_parts != right_parts:
        return (left_parts > right_parts) - (left_parts < right_parts)
    if left_suffix == right_suffix:
        return 0
    if left_suffix == "":
        return 1
    if right_suffix == "":
        return -1
    return (left_suffix > right_suffix) - (left_suffix < right_suffix)


def fallback_source_util(
    info_by_type: dict[str, dict[str, str]],
    fallback_by_target: dict[str, list[str]],
) -> dict[str, str]:
    source_by_target: dict[str, str] = {}
    for target, candidates in fallback_by_target.items():
        available = [candidate for candidate in candidates if candidate in info_by_type]
        if not available:
            raise ValueError(f"Failed to find fallback source: {target}")
        newest_type = available[0]
        for candidate in available[1:]:
            if (
                compare_version_util(
                    info_by_type[candidate]["version"],
                    info_by_type[newest_type]["version"],
                )
                > 0
            ):
                newest_type = candidate
        source_by_target[target] = newest_type
    return source_by_target


def acquire_util(name: str, key: str) -> str:
    file_path = REPO_ROOT / f"{name}.rb"
    if not file_path.exists():
        return ""
    with open(file_path, "r") as file:
        content: str = file.read()
    result: re.Match[str] | None = re.search(rf'{key}\s+"(.*)"', content)
    if result:
        return result.groups()[0]
    else:
        return ""


def sha256_util(url: str) -> str:
    sha256_hash = hashlib.sha256()
    try:
        with requests.get(url, stream=True) as r:
            r.raise_for_status()
            for chunk in r.iter_content(chunk_size=4096):
                sha256_hash.update(chunk)
    except requests.exceptions.RequestException:
        raise RuntimeError("Connection error while downloading")
    return sha256_hash.hexdigest()


def github_sha256_util(release: dict[str, Any], url: str) -> str:
    sha256: str = ""
    for asset in release["assets"]:
        if asset["browser_download_url"] == url:
            if asset["digest"] and asset["digest"][:7] == "sha256:":
                sha256 = asset["digest"][7:]
            break
    if not sha256:
        sha256 = sha256_util(url)
    return sha256


def git_util(url: str, name: str) -> dict[str, str]:
    repo_dir = REPO_ROOT / "repo" / name
    if repo_dir.exists():
        shutil.rmtree(repo_dir)
    try:
        subprocess.run(["git", "clone", url, repo_dir], check=True)
        historyCount: str = subprocess.check_output(
            ["git", "rev-list", "--count", "HEAD"], cwd=repo_dir, text=True
        ).strip()
        shortRev: str = subprocess.check_output(
            ["git", "rev-parse", "--short=7", "HEAD"], cwd=repo_dir, text=True
        ).strip()
        ver: str = f"0.0.{historyCount}_{shortRev}"
        rev: str = subprocess.check_output(
            ["git", "rev-parse", "HEAD"], cwd=repo_dir, text=True
        ).strip()
        branch: str = subprocess.check_output(
            ["git", "branch", "--show-current"], cwd=repo_dir, text=True
        ).strip()
        return {"version": ver, "revision": rev, "branch": branch}
    except subprocess.CalledProcessError as e:
        raise RuntimeError(f"Clone failed: {e}")
