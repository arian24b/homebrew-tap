"""Refresh the tap from stable GitHub releases. Run from the repository root."""

import hashlib
import json
import re
import subprocess
from pathlib import Path
from urllib.request import urlopen


def releases(names):
    fields = [
        f'r{i}: repository(owner:"arian24b", name:"{name}") '
        "{ latestRelease { tagName isDraft isPrerelease tagCommit { oid } } }"
        for i, name in enumerate(names)
    ]
    query = "{ " + " ".join(fields) + " }"
    result = subprocess.check_output(["gh", "api", "graphql", "-f", "query=" + query])
    data = json.loads(result)["data"]
    return {name: data[f"r{i}"]["latestRelease"] for i, name in enumerate(names)}


def checksum(url):
    with urlopen(url, timeout=90) as response:
        return hashlib.file_digest(response, "sha256").hexdigest()


def replace_field(text, field, value):
    updated, count = re.subn(
        rf'^  {field} "[^"]+"$', f'  {field} "{value}"', text, flags=re.MULTILINE
    )
    if count != 1:
        raise ValueError(f"Expected one {field} field")
    return updated


def update(path, release):
    if not release or release["isDraft"] or release["isPrerelease"]:
        return
    tag = release["tagName"]
    match = re.fullmatch(r"v?(\d+\.\d+\.\d+)", tag)
    if not match:
        raise ValueError(f"{path}: unsupported stable release tag {tag!r}")
    version = match[1]
    text = path.read_text()
    old = re.search(r'^  version "(\d+\.\d+\.\d+)"$', text, re.MULTILINE)[1]
    # MirrorKnife used a date before its first versioned release.
    first_tag = (
        path.stem == "mirrorknife"
        and old == "2026.10.12"
        and "version_scheme" not in text
    )
    if first_tag and int(version.split(".")[0]) < 2026:
        text = text.replace(
            f'  version "{old}"', f'  version "{old}"\n  version_scheme 1'
        )
    elif tuple(map(int, version.split("."))) <= tuple(map(int, old.split("."))):
        return
    if path.stem == "cornerblack":
        if tag != "v" + version:
            raise ValueError("CornerBlack asset URLs require a v-prefixed tag")
        url = f"https://github.com/arian24b/CornerBlack/releases/download/{tag}/CornerBlack-arm64.zip"
    else:
        sha = release["tagCommit"]["oid"]
        if not re.fullmatch("[0-9a-f]{40}", sha):
            raise ValueError(f"{path}: invalid release commit")
        url = f"https://github.com/arian24b/{path.stem}/archive/{sha}.tar.gz"
        text = replace_field(text, "url", url)
    text = replace_field(text, "version", version)
    text = replace_field(text, "sha256", checksum(url))
    path.write_text(re.sub(r"^  revision \d+\n", "", text, flags=re.MULTILINE))
    return f"{path.stem} {version}"


if __name__ == "__main__":
    paths = {p.stem: p for p in sorted(Path("Formula").glob("*.rb"))}
    paths["CornerBlack"] = Path("Casks/cornerblack.rb")
    for name, release in releases(paths).items():
        change = update(paths[name], release)
        if change:
            print(change)
