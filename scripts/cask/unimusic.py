from typing import Any

import requests

# isort: split
from util import github_sha256_util, headers, retry_util, update_util


def update() -> None:
    releases: list[dict[str, Any]] = retry_util(
        lambda: requests.get(
            "https://api.github.com/repos/LiteUni/UniMusic/releases?per_page=100",
            headers=headers,
        ).json()
    )
    release = next(
        (
            candidate
            for candidate in releases
            if not candidate["draft"]
            and not candidate["prerelease"]
            and candidate["tag_name"].startswith("app/v")
        ),
        None,
    )
    if release is None:
        raise ValueError("Failed to find the correct release for UniMusic.")
    version = release["tag_name"].removeprefix("app/v")
    url = f"https://github.com/LiteUni/UniMusic/releases/download/app/v{version}/UniMusic-{version}-arm64.dmg"
    sha256 = retry_util(lambda: github_sha256_util(release, url))
    update_util("Casks/unimusic", ver=version, sha256=sha256)
