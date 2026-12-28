from typing import Any

import requests

# isort: split
from util import retry_util, update_util


def update() -> None:
    release: dict[str, Any] = retry_util(
        lambda: requests.get("https://yetanotherbrowser.com/appcast.json").json()
    )
    update_util(
        "Casks/yab",
        ver=f"{release['version']},{release['build']}",
        sha256=release["sha256"],
    )
