from typing import Any

import requests

# isort: split
from util import github_sha256_util, headers, retry_util, update_util


def update() -> None:
    release: dict[str, Any] = retry_util(
        lambda: requests.get(
            "https://api.github.com/repos/topjohnwu/samloader-rs/releases/latest",
            headers=headers,
        ).json()
    )
    url = f"https://github.com/topjohnwu/samloader-rs/releases/download/{release['tag_name']}/samloader-v{release['tag_name']}-macos-universal.zip"
    sha256 = retry_util(lambda: github_sha256_util(release, url))
    update_util("Formula/samloader-rs", ver=release["tag_name"], url=url, sha256=sha256)
