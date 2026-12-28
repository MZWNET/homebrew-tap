import re
from functools import partial
from typing import Any

import requests

# isort: split
from util import (
    fallback_source_util,
    github_sha256_util,
    headers,
    retry_util,
    update_util,
)


def update() -> None:
    formula_by_release_type: dict[str, str] = {
        "stable": "Formula/manboster",
        "rc": "Formula/manboster-rc",
        "beta": "Formula/manboster-beta",
        "canary": "Formula/manboster-canary",
    }
    asset_pattern_by_release_type: dict[str, re.Pattern[str]] = {
        "stable": re.compile(
            r"^manboster_(?P<version>\d+(?:\.\d+)*)_darwin_arm64\.tar\.gz$"
        ),
        "rc": re.compile(
            r"^manboster_(?P<version>\d+(?:\.\d+)*-rc)_darwin_arm64\.tar\.gz$"
        ),
        "beta": re.compile(
            r"^manboster_(?P<version>\d+(?:\.\d+)*-beta)_darwin_arm64\.tar\.gz$"
        ),
        "canary": re.compile(
            r"^manboster_(?P<version>\d+(?:\.\d+)*)-(?P<commit>[0-9a-f]{6,40})_darwin_arm64\.tar\.gz$"
        ),
    }

    def release_type(tag_name: str) -> str:
        if tag_name == "canary":
            return "canary"
        if tag_name.endswith("-rc"):
            return "rc"
        if tag_name.endswith("-beta"):
            return "beta"
        return "stable"

    def asset_info(release: dict[str, Any], release_type_name: str) -> dict[str, str]:
        asset_pattern = asset_pattern_by_release_type[release_type_name]
        for asset in release["assets"]:
            version_match = asset_pattern.match(asset["name"])
            if version_match is None:
                continue
            version = version_match.group("version")
            if release_type_name == "canary":
                version = f"{version},{version_match.group('commit')}"
            return {
                "version": version,
                "url": asset["browser_download_url"],
            }
        raise ValueError(
            f"Failed to find the correct asset for manboster {release_type_name}"
        )

    releases: list[dict[str, Any]] = retry_util(
        lambda: requests.get(
            "https://api.github.com/repos/manboster/manboster/releases?per_page=100",
            headers=headers,
        ).json()
    )
    release_by_type: dict[str, dict[str, Any]] = {
        release_type_name: {} for release_type_name in formula_by_release_type
    }
    for r in releases:
        type_name = release_type(r["tag_name"])
        if release_by_type[type_name] == {}:
            release_by_type[type_name] = r

    missing = [
        release_type_name
        for release_type_name, value in release_by_type.items()
        if value == {} and release_type_name != "beta"
    ]
    if missing:
        raise ValueError(f"Failed to find manboster releases: {', '.join(missing)}")

    info_by_type = {
        release_type_name: asset_info(
            release_by_type[release_type_name], release_type_name
        )
        for release_type_name in formula_by_release_type
        if release_by_type[release_type_name] != {}
    }

    source_type_by_release_type = fallback_source_util(
        info_by_type,
        {
            "stable": ["stable"],
            "rc": ["rc", "stable"],
            "beta": ["beta", "rc", "stable"],
            "canary": ["canary"],
        },
    )

    for release_type_name, formula_name in formula_by_release_type.items():
        source_type = source_type_by_release_type[release_type_name]
        release = release_by_type[source_type]
        info = info_by_type[source_type]
        sha256 = retry_util(partial(github_sha256_util, release, info["url"]))
        update_util(formula_name, ver=info["version"], url=info["url"], sha256=sha256)
