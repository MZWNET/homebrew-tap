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
        if "sd-master" in r["tag_name"]:
            release = r
            break
    if release == {}:
        raise ValueError("Failed to find the correct release for stable-diffusion.cpp.")
    version = release["tag_name"].replace("sd-master-", "0.0.").replace("-", "_")
    url = f"https://github.com/MZWNET/actions/releases/download/{release['tag_name']}/{release['tag_name']}-bin-macos-metal-arm64.zip"
    sha256 = retry_util(lambda: github_sha256_util(release, url))
    update_util("Formula/stable-diffusion.cpp", ver=version, url=url, sha256=sha256)
