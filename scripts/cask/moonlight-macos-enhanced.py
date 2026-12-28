import re
from typing import Any

import requests

# isort: split
from util import github_sha256_util, headers, retry_util, update_util


def update() -> None:
    release: dict[str, Any] = retry_util(
        lambda: requests.get(
            "https://api.github.com/repos/opsbsligm/moonlight-macos-enhanced/releases/latest",
            headers=headers,
            timeout=(5, 30),
        ).json()
    )
    tag_match = re.fullmatch(
        r"v(?P<version>\d+(?:\.\d+)+)-build(?P<build>\d+)",
        release["tag_name"],
    )
    if tag_match is None:
        raise ValueError(
            f"Unexpected release tag for Moonlight Enhanced: {release['tag_name']}"
        )
    version = tag_match.group("version")
    build = tag_match.group("build")
    url = f"https://github.com/opsbsligm/moonlight-macos-enhanced/releases/download/v{version}-build{build}/Moonlight-macOS-Enhanced-arm64.dmg"
    sha256 = retry_util(lambda: github_sha256_util(release, url))
    update_util(
        "Casks/moonlight-macos-enhanced",
        ver=f"{version},{build}",
        sha256=sha256,
    )
