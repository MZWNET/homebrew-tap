from typing import Any

import requests

# isort: split
from util import github_sha256_util, headers, retry_util, update_util


def update() -> None:
    release: dict[str, Any] = retry_util(
        lambda: requests.get(
            "https://api.github.com/repos/safedep/gryph/releases/latest",
            headers=headers,
        ).json()
    )
    version = release["tag_name"].replace("v", "")
    url = f"https://github.com/safedep/gryph/releases/download/v{version}/gryph_Darwin_all.tar.gz"
    sha256 = retry_util(lambda: github_sha256_util(release, url))
    update_util("Formula/gryph", ver=version, url=url, sha256=sha256)
