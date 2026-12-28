from util import acquire_util, retry_util, sha256_util, update_util


def update() -> None:
    # Autodesk has no release feed: bump version and url by hand and clear sha256 to have it refilled.
    if acquire_util("Casks/autocad", "sha256"):
        return
    url = acquire_util("Casks/autocad", "url").replace(
        "#{version}", acquire_util("Casks/autocad", "version")
    )
    sha256 = retry_util(lambda: sha256_util(url))
    update_util("Casks/autocad", sha256=sha256)
