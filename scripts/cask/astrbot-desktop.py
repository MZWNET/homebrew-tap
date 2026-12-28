from typing import Any

import requests

# isort: split
from util import github_sha256_util, retry_util, update_util


def update() -> None:
    release: dict[str, Any] = retry_util(
        lambda: requests.get(
            "https://api.github.com/repos/AstrBotDevs/AstrBot-desktop/releases/latest"
        ).json()
    )
    version = release["tag_name"].replace("v", "")
    url = f"https://github.com/AstrBotDevs/AstrBot-desktop/releases/download/v{version}/AstrBot_{version}_macos_arm64.app.tar.gz"
    sha256 = retry_util(lambda: github_sha256_util(release, url))
    update_util("Casks/astrbot-desktop", ver=version, sha256=sha256)
