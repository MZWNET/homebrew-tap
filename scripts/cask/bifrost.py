from typing import Any

import requests

# isort: split
from util import github_sha256_util, retry_util, update_util


def update() -> None:
    release: dict[str, Any] = retry_util(
        lambda: requests.get(
            "https://api.github.com/repos/zacharee/SamloaderKotlin/releases/latest"
        ).json()
    )
    url = f"https://github.com/zacharee/SamloaderKotlin/releases/download/{release['tag_name']}/bifrost-{release['tag_name']}-mac-aarch64.zip"
    sha256 = retry_util(lambda: github_sha256_util(release, url))
    update_util("Casks/bifrost", ver=release["tag_name"], sha256=sha256)
