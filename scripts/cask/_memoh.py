from typing import Any

import requests

# isort: split
from util import github_sha256_util, headers, retry_util, update_util


def update() -> None:
    release: dict[str, Any] = retry_util(
        lambda: requests.get(
            "https://api.github.com/repos/memohai/Memoh/releases?per_page=1",
            headers=headers,
        ).json()
    )[0]
    version = release["tag_name"].replace("v", "")
    url = f"https://github.com/memohai/Memoh/releases/download/v{version}/Memoh-{version}-mac-arm64.dmg"
    sha256 = retry_util(lambda: github_sha256_util(release, url))
    update_util("Casks/memoh", ver=version, sha256=sha256)
