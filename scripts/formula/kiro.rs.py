from typing import Any

import requests

# isort: split
from util import github_sha256_util, headers, retry_util, update_util


def update() -> None:
    releases: list[dict[str, Any]] = retry_util(
        lambda: requests.get(
            "https://api.github.com/repos/MZWNET/actions/releases?per_page=100",
            headers=headers,
        ).json()
    )
    release: dict[str, Any] = {}
    for r in releases:
        if "kiro-rs" in r["tag_name"]:
            release = r
            break
    if release == {}:
        raise ValueError("Failed to find the correct release for kiro.rs.")
    version = release["tag_name"].replace("kiro-rs-", "").replace("v", "")
    url = f"https://github.com/MZWNET/actions/releases/download/kiro-rs-v{version}/kiro-rs-v{version}-aarch64-apple-darwin.zip"
    sha256 = retry_util(lambda: github_sha256_util(release, url))
    update_util("Formula/kiro.rs", ver=version, url=url, sha256=sha256)
