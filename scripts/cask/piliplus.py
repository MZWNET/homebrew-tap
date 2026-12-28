import re
from typing import Any

import requests

# isort: split
from util import github_sha256_util, headers, retry_util, update_util


def update() -> None:
    def fetch_release() -> dict[str, Any]:
        response = requests.get(
            "https://api.github.com/repos/bggRGjQaUbCoE/PiliPlus/releases/latest",
            headers=headers,
            timeout=(5, 30),
        )
        response.raise_for_status()
        return response.json()

    release: dict[str, Any] = retry_util(fetch_release)
    tag: str = release["tag_name"]
    if re.fullmatch(r"[0-9A-Za-z._+-]+", tag) is None:
        raise ValueError(f"Unexpected release tag for PiliPlus: {tag}")
    asset_match: re.Match[str] | None = None
    for asset in release["assets"]:
        asset_match = re.fullmatch(
            r"PiliPlus_macos_(?P<version>\d+(?:\.\d+)+)\+(?P<build>\d+)\.dmg",
            asset["name"],
        )
        if asset_match is not None:
            break
    if asset_match is None:
        raise ValueError("Failed to find the correct asset for PiliPlus.")
    version = asset_match.group("version")
    build = asset_match.group("build")
    url = f"https://github.com/bggRGjQaUbCoE/PiliPlus/releases/download/{tag}/PiliPlus_macos_{version}%2B{build}.dmg"
    sha256 = retry_util(lambda: github_sha256_util(release, url))
    update_util(
        "Casks/piliplus",
        ver=f"{version},{build}",
        url=url,
        sha256=sha256,
    )
