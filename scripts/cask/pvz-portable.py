from typing import Any

import requests

# isort: split
from util import github_sha256_util, headers, retry_util, update_util


def update() -> None:
    release: dict[str, Any] = retry_util(
        lambda: requests.get(
            "https://api.github.com/repos/MZWNET/pvz_mac_app/releases/latest",
            headers=headers,
        ).json()
    )
    version = release["tag_name"].replace("v", "")
    url = f"https://github.com/MZWNET/pvz_mac_app/releases/download/v{version}/PvZ-Portable-{version}-arm64.dmg"
    sha256 = retry_util(lambda: github_sha256_util(release, url))
    update_util("Casks/pvz-portable", ver=version, sha256=sha256)
