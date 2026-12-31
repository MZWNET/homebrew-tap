import re
from typing import Any

import requests

# isort: split
from util import github_sha256_util, headers, retry_util, update_util


def update() -> None:
    def fetch_releases() -> list[dict[str, Any]]:
        response = requests.get(
            "https://api.github.com/repos/sannidhyaroy/Soduto/releases?per_page=100",
            headers=headers,
            timeout=(5, 30),
        )
        response.raise_for_status()
        return response.json()

    releases: list[dict[str, Any]] = retry_util(fetch_releases)
    tag_pattern = re.compile(r"v(?P<version>\d+(?:\.\d+)+)")
    release: dict[str, Any] | None = None
    version = ""
    for candidate in releases:
        if candidate["draft"] or candidate["prerelease"]:
            continue
        match = tag_pattern.fullmatch(candidate["tag_name"])
        if match is None:
            continue
        if not any(asset["name"] == "Soduto.dmg" for asset in candidate["assets"]):
            continue
        release = candidate
        version = match.group("version")
        break
    if release is None:
        raise ValueError("Failed to find the correct release for Soduto.")
    url = f"https://github.com/sannidhyaroy/Soduto/releases/download/v{version}/Soduto.dmg"
    sha256 = retry_util(lambda: github_sha256_util(release, url))
    update_util("Casks/soduto", ver=version, sha256=sha256)
