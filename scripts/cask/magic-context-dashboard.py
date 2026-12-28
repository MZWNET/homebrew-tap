from typing import Any

import requests

# isort: split
from util import github_sha256_util, headers, retry_util, update_util


def update() -> None:
    releases: list[dict[str, Any]] = retry_util(
        lambda: requests.get(
            "https://api.github.com/repos/cortexkit/magic-context/releases?per_page=100",
            headers=headers,
        ).json()
    )
    release: dict[str, Any] = {}
    for r in releases:
        if r["tag_name"].startswith("dashboard-v"):
            release = r
            break
    if release == {}:
        raise ValueError(
            "Failed to find the correct release for Magic Context Dashboard."
        )
    version = release["tag_name"].replace("dashboard-v", "")
    url = f"https://github.com/cortexkit/magic-context/releases/download/dashboard-v{version}/magic-context-dashboard-darwin-arm64.dmg"
    sha256 = retry_util(lambda: github_sha256_util(release, url))
    update_util("Casks/magic-context-dashboard", ver=version, sha256=sha256)
