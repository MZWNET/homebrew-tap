from typing import Any

import requests

# isort: split
from util import github_sha256_util, headers, retry_util, update_util


def update() -> None:
    release: dict[str, Any] = retry_util(
        lambda: requests.get(
            "https://api.github.com/repos/puzige/CloudflareWarpSpeedTest/releases/latest",
            headers=headers,
        ).json()
    )
    version = release["tag_name"].replace("v", "")
    url = f"https://github.com/puzige/CloudflareWarpSpeedTest/releases/download/v{version}/CloudflareWarpSpeedTest-v{version}-darwin-arm64.tar.gz"
    sha256 = retry_util(lambda: github_sha256_util(release, url))
    update_util("Formula/cloudflarewarpspeedtest", ver=version, url=url, sha256=sha256)
