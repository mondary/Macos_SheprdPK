#!/usr/bin/env python3
"""Export and check the PK feature patches against the pinned upstream tree."""

import argparse
import os
from fnmatch import fnmatchcase
from pathlib import Path
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parent
VENDOR = ROOT.parent / "vendor"
SERIES = ROOT / "features"
BASE = "7eafcb13873d0f85814be131800858e3fbde1c31"  # v20261123.1

# First matching rule owns a file. Shared entry points belong to the final
# integration patch; the feature patches carry the dedicated implementation.
FEATURES = {
    "01-pk-launch": ("src/control.rs",),
    "02-project-groups": (
        "src/sidebar/hosted/group_actions.rs", "src/sidebar/hosted/project_groups.rs",
        "src/sidebar/hosted/devices.rs", "moonframe/app/mods/worktrees/*",
    ),
    "03-sidebar-folders-and-local-git-counts": (
        "src/sidebar/*", "crates/sheprd-vcs/*", "src/config/sidebar_style.rs",
        "src/config/tests/sidebar_style.rs", "src/menu/git*", "src/palette/project_open.rs",
    ),
    "04-changed-panel": ("src/changes_panel.rs", "*changed_panel.rs", "*changes_panel.rs"),
    "05-project-lifecycle-and-finder": (
        "src/browser/*", "src/menu/workspace*", "src/core_terminals/*",
        "*worktree-popover.ftl",
    ),
    "06-edge-light": ("*edge_light*", "*indicators*", "src/settings_window/ui/swatches.rs"),
    "07-orca-indicators": ("moonframe/app/components/sheprd-status-dot.luau",),
    "08-details-multigit-material-icons": (
        "moonframe/app/components/sheprd-repository-picker.luau", "moonframe/app/mods/details/*",
        "moonframe/app/mods/explorer/*", "moonframe/app/providers/*", "moonframe/tests/repositories.py",
    ),
    "09-details-layout-and-status-bar": (
        "moonframe/app/main.luau", "moonframe/app/style.luau", "moonframe/app/mods/status/*",
        "moonframe/tests/details.luau", "scripts/check-moonframe-details.sh", "src/window/status_bar.rs",
        "src/window/host_regions.rs", "src/caffeine.rs",
    ),
    "10-about-and-release-check": (
        "src/about*", "*about.ftl", "src/update_panel*", "crates/sheprd-updater/*",
        "README*", "docs/pk/*",
    ),
    "11-shared-integration": ("*",),
}


def git(*args, env=None, data=None):
    return subprocess.run(
        ["git", "-C", VENDOR, *args], check=True, env=env, input=data,
        stdout=subprocess.PIPE,
    ).stdout


def patches():
    paths = git("diff", "--name-only", "--no-renames", "-z", BASE).decode().split("\0")
    groups = {name: [] for name in FEATURES}
    for path in filter(None, paths):
        relative = path.removeprefix("crates/sheprd-gpui/")
        name = next(name for name, globs in FEATURES.items() if any(
            fnmatchcase(relative, pattern) for pattern in globs
        ))
        groups[name].append(path)
    return {
        f"{name}.patch": git("diff", "--binary", "--no-renames", "--no-ext-diff", BASE, "--", *files)
        for name, files in groups.items() if files
    }


def verify(series, base, expected=None):
    with tempfile.TemporaryDirectory(prefix="sheprdpk-patches-") as directory:
        env = {**os.environ, "GIT_INDEX_FILE": str(Path(directory) / "index")}
        git("read-tree", base, env=env)
        for name, data in series.items():
            try:
                git("apply", "--cached", "--whitespace=nowarn", env=env, data=data)
            except subprocess.CalledProcessError as error:
                raise SystemExit(f"Patch does not apply: {name}") from error
        if expected is not None:
            actual = git("diff", "--cached", "--binary", "--no-renames", "--no-ext-diff", base, env=env)
            if actual != expected:
                raise SystemExit("Replayed patches differ from the PK source tree")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mode", choices=("export", "check", "trial"))
    parser.add_argument("--base", default=BASE, help="upstream commit for trial")
    parser.add_argument("--feature", help="one patch filename for trial")
    args = parser.parse_args()
    if args.mode == "trial":
        names = (SERIES / "series").read_text().splitlines()
        if args.feature:
            if args.feature not in names:
                parser.error(f"unknown patch: {args.feature}")
            names = [args.feature]
        verify({name: (SERIES / name).read_bytes() for name in names}, args.base)
        print(f"{len(names)} patches apply to {args.base}")
        return
    series = patches()
    verify(series, BASE, git("diff", "--binary", "--no-renames", "--no-ext-diff", BASE, "--"))
    if args.mode == "export":
        SERIES.mkdir(exist_ok=True)
        for name, data in series.items():
            (SERIES / name).write_bytes(data)
        (SERIES / "series").write_text("".join(f"{name}\n" for name in series))
    else:
        if (SERIES / "series").read_text().splitlines() != list(series):
            raise SystemExit("Patch list differs from the PK source tree")
        for name, data in series.items():
            if (SERIES / name).read_bytes() != data:
                raise SystemExit(f"Patch is out of date: {name}")
    print(f"{len(series)} patches replay to the exact PK source tree from {BASE}")


if __name__ == "__main__":
    main()
