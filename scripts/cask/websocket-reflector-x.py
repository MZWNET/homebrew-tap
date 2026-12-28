from typing import Any

import requests

# isort: split
from util import github_sha256_util, retry_util, update_util


def update() -> None:
    release: dict[str, Any] = retry_util(
        lambda: requests.get(
            "https://api.github.com/repos/XDSEC/WebSocketReflectorX/releases/latest"
        ).json()
    )
    url = f"https://github.com/XDSEC/WebSocketReflectorX/releases/download/{release['tag_name']}/WebSocketReflectorX-{release['tag_name']}-macos-aarch64.dmg"
    sha256 = retry_util(lambda: github_sha256_util(release, url))
    update_util("Casks/websocket-reflector-x", ver=release["tag_name"], sha256=sha256)
