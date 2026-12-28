from typing import Any

import requests

# isort: split
from util import github_sha256_util, headers, retry_util, update_util


def update() -> None:
    release: dict[str, Any] = retry_util(
        lambda: requests.get(
            "https://api.github.com/repos/PraxisGrove/Saymore/releases/latest",
            headers=headers,
        ).json()
    )
    version = release["tag_name"].replace("v", "")
    url = f"https://github.com/PraxisGrove/Saymore/releases/download/v{version}/Saymore_{version}_universal.dmg"
    sha256 = retry_util(lambda: github_sha256_util(release, url))
    update_util("Casks/saymore", ver=version, sha256=sha256)
