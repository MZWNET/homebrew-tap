from typing import Any

import requests

# isort: split
from util import github_sha256_util, headers, retry_util, update_util


def update() -> None:
    release: dict[str, Any] = retry_util(
        lambda: requests.get(
            "https://api.github.com/repos/Weiss-UltimateSavior/Tyranor-Mac/releases/latest",
            headers=headers,
        ).json()
    )
    version = release["tag_name"].replace("v", "")
    url = f"https://github.com/Weiss-UltimateSavior/Tyranor-Mac/releases/download/v{version}/TyranorMac-{version}.dmg"
    sha256 = retry_util(lambda: github_sha256_util(release, url))
    update_util("Casks/tyranor-mac", ver=version, sha256=sha256)
