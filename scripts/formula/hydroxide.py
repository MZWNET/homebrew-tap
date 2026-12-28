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
        if "hydroxide" in r["tag_name"]:
            release = r
            break
    if release == {}:
        raise ValueError("Failed to find the correct release for hydroxide.")
    version = release["tag_name"].replace("hydroxide-", "").replace("v", "")
    url = f"https://github.com/MZWNET/actions/releases/download/hydroxide-v{version}/hydroxide-v{version}-macos-arm64.zip"
    sha256 = retry_util(lambda: github_sha256_util(release, url))
    update_util("Formula/hydroxide", ver=version, url=url, sha256=sha256)
