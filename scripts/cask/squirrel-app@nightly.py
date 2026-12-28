import re
from typing import Any

import requests

# isort: split
from util import headers, retry_util, update_util


def update() -> None:
    def fetch_release() -> dict[str, Any]:
        response = requests.get(
            "https://api.github.com/repos/rime/squirrel/releases/tags/latest",
            headers=headers,
            timeout=(5, 30),
        )
        response.raise_for_status()
        return response.json()

    release: dict[str, Any] = retry_util(fetch_release)
    matched_asset: dict[str, Any] | None = None
    version = ""
    for asset in release["assets"]:
        asset_match = re.fullmatch(
            r"Squirrel-(?P<version>\d+(?:\.\d+)+)\.pkg",
            asset["name"],
        )
        if asset_match is not None:
            matched_asset = asset
            version = asset_match.group("version")
            break
    if matched_asset is None:
        raise ValueError("Failed to find the correct asset for Squirrel Nightly.")
    updated_at = re.sub(r"[^0-9]", "", matched_asset["updated_at"])
    if len(updated_at) != 14:
        raise ValueError(
            f"Unexpected updated_at for Squirrel Nightly: {matched_asset['updated_at']}"
        )
    digest = matched_asset.get("digest") or ""
    if re.fullmatch(r"sha256:[0-9a-f]{64}", digest) is None:
        raise ValueError(
            f"Missing or invalid sha256 digest for Squirrel Nightly: {digest}"
        )
    sha256 = digest.removeprefix("sha256:")
    update_util(
        "Casks/squirrel-app@nightly", ver=f"{version},{updated_at}", sha256=sha256
    )
