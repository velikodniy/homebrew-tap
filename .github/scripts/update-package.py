#!/usr/bin/env python3

import argparse
import json
import os
import re
import subprocess
import sys
from pathlib import Path

VERSION = r"[0-9]+\.[0-9]+\.[0-9]+(?:-[0-9A-Za-z-]+(?:\.[0-9A-Za-z-]+)*)?(?:\+[0-9A-Za-z-]+(?:\.[0-9A-Za-z-]+)*)?"
SHA256 = r"[a-f0-9]{64}"

DUAL_CASKS = {"greycard", "imhex", "rapidraw"}
CASKS = DUAL_CASKS | {"deja", "unsloth"}
NPM_SCOPES = {"qmd": "@tobilu", "openspec": "@fission-ai"}

# Match each digest to its asset, not to the order of the platform blocks.
ARCHIVES = {
    "antigravity-cli": {
        "mac_arm_sha256": "cli_mac_arm64.tar.gz",
        "mac_intel_sha256": "cli_mac_x64.tar.gz",
        "linux_arm_sha256": "cli_linux_arm64.tar.gz",
        "linux_intel_sha256": "cli_linux_x64.tar.gz",
    },
    "cgt-tool": {
        "mac_arm_sha256": "cgt-tool-macos-aarch64",
        "mac_intel_sha256": "cgt-tool-macos-x86_64",
        "linux_arm_sha256": "cgt-tool-linux-aarch64",
        "linux_intel_sha256": "cgt-tool-linux-x86_64",
    },
    "opencode": {
        "sha_darwin_arm64": "opencode-darwin-arm64.zip",
        "sha_darwin_x64": "opencode-darwin-x64.zip",
        "sha_linux_arm64": "opencode-linux-arm64.tar.gz",
        "sha_linux_x64": "opencode-linux-x64.tar.gz",
    },
}
PACKAGES = CASKS | NPM_SCOPES.keys() | ARCHIVES.keys()


def version_key(version: str) -> tuple:
    if not re.fullmatch(VERSION, version):
        raise ValueError(f"Invalid release version: {version}")
    core, _, prerelease = version.partition("+")[0].partition("-")
    identifiers = tuple(
        (0, int(part)) if part.isdigit() else (1, part)
        for part in prerelease.split(".") if prerelease
    )
    return tuple(map(int, core.split("."))), not prerelease, identifiers


def tap_version(content: str) -> str:
    explicit = re.findall(r'^  version "([^"]+)"$', content, re.MULTILINE)
    if explicit:
        versions = set(explicit)
    else:
        # Some formulae derive their version from a GitHub release or npm tarball URL.
        urls = re.findall(r'^ +url "([^"]+)"$', content, re.MULTILINE)
        versions = set()
        for url in urls:
            match = re.search(rf"/releases/download/v({VERSION})/|/-/[^/]+?-({VERSION})\.tgz$", url)
            if match:
                versions.add(match[1] or match[2])
    if len(versions) != 1:
        raise ValueError(f"Expected one release version, found {sorted(versions)}")
    return versions.pop()


def npm_prefix(package: str) -> str:
    return f"https://registry.npmjs.org/{NPM_SCOPES[package]}/{package}/-/{package}-"


def antigravity_url_pattern(asset: str) -> str:
    # The manifest supplies a build-specific URL. It must be a literal Ruby string.
    return rf'https://[^/"\\#?\s]+/(?:[^"\\#?\s]+/)?{re.escape(asset)}'


def validate_release(package: str, data: dict[str, str]) -> str:
    if package in ARCHIVES:
        digests = ARCHIVES[package].keys()
    elif package in DUAL_CASKS:
        digests = {"sha256_arm64", "sha256_intel"}
    else:
        digests = {"sha256"}

    fields = set(digests)
    if package != "cgt-tool":
        fields.add("version")
    if package in {"deja", "cgt-tool"}:
        fields.add("tag")
    if package in NPM_SCOPES:
        fields.add("tarball_url")
    if package == "antigravity-cli":
        fields.update(key.replace("_sha256", "_url") for key in digests)
    if data.keys() != fields:
        raise ValueError(f"Missing or unexpected fields: {sorted(fields ^ data.keys())}")

    version = data["tag"][1:] if package == "cgt-tool" else data["version"]
    if not re.fullmatch(VERSION, version) or ("tag" in data and data["tag"] != f"v{version}"):
        raise ValueError("Invalid release version or tag")
    for key in digests:
        if not re.fullmatch(SHA256, data[key]):
            raise ValueError(f"Invalid SHA-256: {key}")
    if package in NPM_SCOPES and data["tarball_url"] != f"{npm_prefix(package)}{version}.tgz":
        raise ValueError("Unexpected npm tarball URL")
    if package == "antigravity-cli":
        for key, asset in ARCHIVES[package].items():
            url = data[key.replace("_sha256", "_url")]
            if not re.fullmatch(antigravity_url_pattern(asset), url) or not url.isprintable():
                raise ValueError(f"Invalid URL for {asset}")
    return version


def replace_one(content: str, pattern: str, replacement: str) -> str:
    updated, count = re.subn(pattern, replacement, content, flags=re.MULTILINE)
    if count != 1:
        raise ValueError(f"Expected one match for {pattern}, found {count}")
    return updated


def render_cask(content: str, data: dict[str, str]) -> str:
    if "sha256" in data:
        return replace_one(content, rf'^  sha256 "{SHA256}"$', f'  sha256 "{data["sha256"]}"')
    content = replace_one(
        content, rf'^(  sha256 arm: +)"{SHA256}",$', rf'\g<1>"{data["sha256_arm64"]}",'
    )
    return replace_one(
        content, rf'^(         intel: +)"{SHA256}"$', rf'\g<1>"{data["sha256_intel"]}"'
    )


def render_npm(package: str, content: str, data: dict[str, str]) -> str:
    prefix = npm_prefix(package)
    url = data["tarball_url"]
    content = replace_one(content, rf'^  url "{re.escape(prefix)}{VERSION}\.tgz"$', f'  url "{url}"')
    return replace_one(content, rf'^  sha256 "{SHA256}"$', f'  sha256 "{data["sha256"]}"')


def render(package: str, content: str, data: dict[str, str], version: str) -> str:
    if package in CASKS or package == "antigravity-cli":
        content = replace_one(content, r'^  version "[^"\n]+"$', f'  version "{version}"')
    if package in CASKS:
        return render_cask(content, data)
    if package in NPM_SCOPES:
        return render_npm(package, content, data)

    for key, asset in ARCHIVES[package].items():
        if package == "antigravity-cli":
            url = data[key.replace("_sha256", "_url")]
            pattern = antigravity_url_pattern(asset)
        else:
            pattern = rf'(https://github\.com/[^"\n]+/releases/download/)v{VERSION}/{re.escape(asset)}'
            url = rf"\g<1>v{version}/{asset}"
        content = replace_one(
            content,
            rf'^      url "{pattern}"\n      sha256 "{SHA256}"$',
            f'      url "{url}"\n      sha256 "{data[key]}"',
        )
    return content


def head_blob(path: Path) -> str:
    return subprocess.check_output(["git", "rev-parse", "--verify", f"HEAD:{path}"], text=True).strip()


def should_commit(path: Path, candidate: str, base_blob: str, original: str, updated: str) -> bool:
    if tap_version(updated) != candidate:
        raise ValueError(f"Expected version {candidate} after updating the package")

    if updated == original:
        print(f"{path} is already up to date.")
        return False

    # Equal versions can have different checksums. Never replay old release data
    # over another writer's changes, including on a partial workflow rerun.
    if head_blob(path) != base_blob:
        raise ValueError("File changed since preparation. Start a new workflow run for fresh metadata.")
    return True


def publish(package: str, path: Path, data: dict[str, str], version: str, base_blob: str) -> None:
    # Actions compares strings without regard to case, but Git refs are case-sensitive.
    if os.environ.get("GITHUB_REF") != "refs/heads/main":
        raise ValueError("Refusing to publish from a ref other than refs/heads/main.")

    strict = package in CASKS or package == "qmd"
    status = ["git", "status", "--porcelain", "--untracked-files=all"]
    if not strict:
        status.extend(["--", str(path)])
    changes = subprocess.check_output(status, text=True)
    if changes:
        raise ValueError(f"Unexpected working tree changes:\n{changes}")

    original = path.read_text()
    current = tap_version(original)
    if version_key(version) < version_key(current):
        print(f"Skipping {path}: {version} is older than {current} on main.", file=sys.stderr)
        return

    updated = render(package, original, data, version)
    if not should_commit(path, version, base_blob, original, updated):
        return

    path.write_text(updated)
    if strict and subprocess.check_output(status, text=True) != f" M {path}\n":
        raise ValueError(f"Expected only {path} to change")
    subprocess.run(["git", "diff", "--check", "--", path], check=True)
    message = f'Update {package} to {data.get("tag", version)}'
    # A path-limited add would still include other files already in the index.
    subprocess.run(["git", "commit", "--only", "-m", message, "--", path], check=True)
    subprocess.run(["git", "push", "origin", "HEAD:refs/heads/main"], check=True)


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("operation", choices=["prepare", "render", "publish"])
    parser.add_argument("package", choices=sorted(PACKAGES))
    args = parser.parse_args()
    package = args.package
    path = Path("Casks" if package in CASKS else "Formula") / f"{package}.rb"

    data = json.loads(os.environ["UPDATE_DATA"])
    if not isinstance(data, dict) or not all(isinstance(value, str) for value in data.values()):
        raise ValueError("Expected a JSON object of release strings")
    if args.operation == "prepare":
        base_blob = head_blob(path)
    else:
        base_blob = data.pop("base_blob", "")
        if not re.fullmatch(r"[0-9a-f]{40}", base_blob):
            raise ValueError("Invalid or missing base_blob")
    version = validate_release(package, data)
    if args.operation == "publish":
        publish(package, path, data, version, base_blob)
        return

    original = path.read_text()
    updated = render(package, original, data, version)
    if args.operation == "render":
        if updated != original:
            path.write_text(updated)
    else:
        data["base_blob"] = base_blob
        with open(os.environ["GITHUB_OUTPUT"], "a") as output:
            print(f"data={json.dumps(data)}", file=output)
            print(f"changed={str(original != updated).lower()}", file=output)


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
        raise SystemExit(str(error)) from error
