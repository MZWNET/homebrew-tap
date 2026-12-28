from typing import Any

import requests

# isort: split
from util import github_sha256_util, headers, retry_util, update_util


def update() -> None:
    release: dict[str, Any] = retry_util(
        lambda: requests.get(
            "https://api.github.com/repos/kaitranntt/CLIProxyAPIPlus/releases/latest",
            headers=headers,
        ).json()
    )
    url = f"https://github.com/kaitranntt/CLIProxyAPIPlus/releases/download/{release['tag_name']}/CLIProxyAPIPlus_{release['tag_name'].replace('v', '')}_darwin_aarch64_no-plugin.tar.gz"
    sha256 = retry_util(lambda: github_sha256_util(release, url))
    update_util(
        "Formula/cliproxyapiplus",
        ver=release["tag_name"].replace("v", "").replace("-", ","),
        url=url,
        sha256=sha256,
    )
