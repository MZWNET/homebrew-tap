import re
from typing import Any

import requests

# isort: split
from util import retry_util, sha256_util, update_util


def update() -> None:
    def fetch_release() -> dict[str, Any]:
        response = requests.get(
            "https://git.unom.io/api/v1/repos/unom/punktfunk/releases/latest",
            timeout=(5, 30),
        )
        response.raise_for_status()
        return response.json()

    def fetch_sha256(url: str) -> str:
        response = requests.get(url, timeout=(5, 30))
        response.raise_for_status()
        parts = response.text.split()
        if not parts:
            raise ValueError(f"Empty checksum file: {url}")
        candidate = parts[0].lower()
        if re.fullmatch(r"[0-9a-f]{64}", candidate) is None:
            raise ValueError(f"Unexpected checksum format at {url}: {parts[0]}")
        return candidate

    release: dict[str, Any] = retry_util(fetch_release)
    tag_match = re.fullmatch(r"v(?P<version>\d+(?:\.\d+)+)", release["tag_name"])
    if tag_match is None:
        raise ValueError(f"Unexpected release tag for Punktfunk: {release['tag_name']}")
    version = tag_match.group("version")
    assets_by_name = {
        asset["name"]: asset["browser_download_url"] for asset in release["assets"]
    }
    for cask_name, asset_name in [
        ("Casks/punktfunk", f"Punktfunk-{version}.dmg"),
        ("Casks/punktfunk-host", f"Punktfunk-Host-{version}.dmg"),
    ]:
        asset_url = assets_by_name.get(asset_name)
        if asset_url is None:
            raise ValueError(
                f"Failed to find asset {asset_name} for Punktfunk {version}"
            )
        checksum_url = assets_by_name.get(f"{asset_name}.sha256")
        if checksum_url is not None:
            sha256 = retry_util(lambda url=checksum_url: fetch_sha256(url))
        else:
            sha256 = retry_util(lambda url=asset_url: sha256_util(url))
        update_util(cask_name, ver=version, sha256=sha256)
