import re
from typing import Any

import requests

# isort: split
from util import github_sha256_util, headers, retry_util, update_util


def update() -> None:
    def fetch_release() -> dict[str, Any]:
        response = requests.get(
            "https://api.github.com/repos/Chevey339/kelivo/releases/latest",
            headers=headers,
            timeout=(5, 30),
        )
        response.raise_for_status()
        return response.json()

    release: dict[str, Any] = retry_util(fetch_release)
    version = release["tag_name"].removeprefix("v")
    asset_pattern = re.compile(
        rf"Kelivo_macos_{re.escape(version)}\+(?P<build>\d+)\.dmg"
    )
    asset_match: re.Match[str] | None = None
    for asset in release["assets"]:
        asset_match = asset_pattern.fullmatch(asset["name"])
        if asset_match is not None:
            break
    if asset_match is None:
        raise ValueError("Failed to find the correct asset for Kelivo.")
    build = asset_match.group("build")
    url = f"https://github.com/Chevey339/kelivo/releases/download/v{version}/Kelivo_macos_{version}%2B{build}.dmg"
    sha256 = retry_util(lambda: github_sha256_util(release, url))
    update_util("Casks/kelivo", ver=f"{version},{build}", sha256=sha256)
