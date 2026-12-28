from typing import Any

import requests

# isort: split
from util import github_sha256_util, retry_util, update_util


def update() -> None:
    release: dict[str, Any] = retry_util(
        lambda: requests.get(
            "https://api.github.com/repos/BigPizzaV3/CodexPlusPlus/releases/latest"
        ).json()
    )
    version = release["tag_name"].replace("v", "")
    url = f"https://github.com/BigPizzaV3/CodexPlusPlus/releases/download/v{version}/CodexPlusPlus-{version}-macos-universal.dmg"
    sha256 = retry_util(lambda: github_sha256_util(release, url))
    update_util("Casks/codex-plus-plus", ver=version, sha256=sha256)
