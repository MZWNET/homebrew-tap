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
    def sing_box_formula_sources(
        releases: list[dict[str, Any]],
    ) -> dict[str, dict[str, Any]]:
        release_by_type: dict[str, dict[str, Any]] = {
            "stable": {},
            "rc": {},
            "beta": {},
            "alpha": {},
        }

        def release_type(tag_name: str) -> str:
            version = tag_name.removeprefix("v")
            if re.match(r"^\d+(?:\.\d+)*-alpha(?:\.\d+)*$", version):
                return "alpha"
            if re.match(r"^\d+(?:\.\d+)*-beta(?:\.\d+)*$", version):
                return "beta"
            if re.match(r"^\d+(?:\.\d+)*-rc(?:\.\d+)*$", version):
                return "rc"
            if re.match(r"^\d+(?:\.\d+)*$", version):
                return "stable"
            return ""

        def asset_info(release: dict[str, Any]) -> dict[str, str]:
            version = release["tag_name"].removeprefix("v")
            asset_name = f"sing-box-{version}-darwin-arm64.tar.gz"
            for asset in release["assets"]:
                if asset["name"] != asset_name:
                    continue
                return {
                    "version": version,
                    "url": asset["browser_download_url"],
                }
            raise ValueError(f"Failed to find the correct asset for sing-box {version}")

        for release in releases:
            type_name = release_type(release["tag_name"])
            if type_name and release_by_type[type_name] == {}:
                release_by_type[type_name] = release

        info_by_type = {
            release_type_name: asset_info(release)
            for release_type_name, release in release_by_type.items()
            if release != {}
        }

        source_type_by_channel = fallback_source_util(
            info_by_type,
            {
                "alpha": ["alpha", "beta", "rc", "stable"],
                "beta": ["beta", "rc", "stable"],
                "rc": ["rc", "stable"],
            },
        )

        return {
            channel: {
                "release": release_by_type[source_type],
                "version": info_by_type[source_type]["version"],
                "url": info_by_type[source_type]["url"],
            }
            for channel, source_type in source_type_by_channel.items()
        }

    releases: list[dict[str, Any]] = retry_util(
        lambda: requests.get(
            "https://api.github.com/repos/SagerNet/sing-box/releases?per_page=100",
            headers=headers,
        ).json()
    )
    formula_by_channel: dict[str, str] = {
        "alpha": "Formula/sing-box-alpha",
        "beta": "Formula/sing-box-beta",
        "rc": "Formula/sing-box-rc",
    }
    cask_by_channel: dict[str, str] = {
        "alpha": "Casks/sfm@alpha",
        "beta": "Casks/sfm@beta",
        "rc": "Casks/sfm@rc",
    }
    sources = sing_box_formula_sources(releases)

    def sfm_asset_url(release: dict[str, Any], version: str) -> str:
        asset_name = f"SFM-{version}-Apple.pkg"
        for asset in release["assets"]:
            if asset["name"] == asset_name:
                return asset["browser_download_url"]
        raise ValueError(f"Failed to find the correct asset for SFM {version}")

    for channel, source in sources.items():
        sha256 = retry_util(
            partial(github_sha256_util, source["release"], source["url"])
        )
        update_util(
            formula_by_channel[channel],
            ver=source["version"],
            url=source["url"],
            sha256=sha256,
        )
    for channel, source in sources.items():
        sfm_url = sfm_asset_url(source["release"], source["version"])
        sfm_sha256 = retry_util(partial(github_sha256_util, source["release"], sfm_url))
        update_util(
            cask_by_channel[channel],
            ver=source["version"],
            sha256=sfm_sha256,
        )
