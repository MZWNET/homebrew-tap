from util import acquire_util, git_util, retry_util, sha256_util, update_util


def update() -> None:
    release: dict[str, str] = retry_util(
        lambda: git_util(acquire_util("Formula/hfd", "head"), "hfd")
    )
    url = f"{acquire_util('Formula/hfd', 'homepage')}/raw/{release['revision']}/hfd.sh"
    sha256 = retry_util(lambda: sha256_util(url))
    update_util("Formula/hfd", ver=release["version"], url=url, sha256=sha256)
