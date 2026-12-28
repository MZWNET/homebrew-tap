from typing import Any

import requests

# isort: split
from util import github_sha256_util, headers, retry_util, update_util


def update() -> None:
    release: dict[str, Any] = retry_util(
        lambda: requests.get(
            "https://api.github.com/repos/burakgon/openzip-mac/releases/latest",
            headers=headers,
        ).json()
    )
    version = release["tag_name"].replace("v", "")
    url = f"https://github.com/burakgon/openzip-mac/releases/download/v{version}/OpenZip.dmg"
    sha256 = retry_util(lambda: github_sha256_util(release, url))
    update_util("Casks/openzip", ver=version, sha256=sha256)
