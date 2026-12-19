# SheprdPK

Version **2026.12.20** · [Français](README.md) · [Changelog](CHANGELOG.md)

SheprdPK: the [Sheprd](https://github.com/sheprd-labs/sheprd) client and the local profiles that go with it. This repository holds both: the fork's source as a submodule, the configuration files and scripts beside it.

| Folder | Role |
| --- | --- |
| `vendor/` | Sheprd's source, a submodule of the fork [mondary/sheprd](https://github.com/mondary/sheprd) — fork changes and upstream pull requests |
| `patch/` | Local profiles, interface overrides, configuration links and the app update |

## Install

```sh
git clone --recurse-submodules https://github.com/mondary/Macos_SheprdPK
cd Macos_SheprdPK
./patch/link-configs.sh
```

## Local profiles

| Edit here | Path used by Sheprd |
| --- | --- |
| `patch/sheprd/` | Preserved legacy profile; not installed into official Sheprd |
| `patch/sheprd-moonframe/` | `${XDG_CONFIG_HOME:-$HOME/.config}/sheprd-moonframe` |
| `patch/.local/config-gpui.local.toml` | `${XDG_CONFIG_HOME:-$HOME/.config}/herdr/config-gpui-pk.local.toml` |

`./patch/link-configs.sh` installs PK links without overwriting existing files. It archives old links that injected the PK profile into official Sheprd. Both apps keep separate Moonframe profiles, preferences, window state and saved-tab files, so they can stay open together.

The local TOML contains credentials and stays out of Git. The installed Material Icon Theme assets (`material/icons/`, `material/png/`, `material/material-icons.json`) also stay out of Git. Copy them from an existing installation to use the same icons on another machine.

## The application

Under **Settings → Labs → Creator profiles**, “Apply PK” applies the PK theme, compact layout and Orca indicators, and opens Details. If needed, restart the app to open its Moonframe Spaces/Details window. “Restore previous” restores the settings and Details position saved before the first application; unrelated preferences, devices and credentials are preserved.

Spaces filters offer two separate choices: Working, Blocked, Done, Idle and Unknown states combine, while “Today · any status” shows the sessions used today whatever their state. Picking a state clears Today, and vice versa; “All” clears both, and opening the panel applies nothing. A group's dot reflects the sessions shown. In the multi-device view, each host keeps its own section and remote folders, including `/`.

The **Spaces** bar groups sessions automatically by parent folder, with no group to create by hand. Spaces labels are localized in French and English (`locales/{fr,en-US}/worktrees.ftl`) from the system language; French is also selectable under **Settings > Language** with the main Settings and General page labels. Any group can have several **leads**: click a session's star to add it to the group's leads, which stay at the top; its star becomes filled and the lead badge appears in the group header. Clicking a filled star removes that session from the leads. A group header's pin keeps its project visible in Today even when none of its sessions was launched that day; it is remembered across launches and does not bypass status filters. Working, Blocked, Done, Idle, and Unknown status filters combine and hide groups with no matching session; Show all reveals them. Search filters sessions and groups, and the collapsed bar keeps each project tile with its agent state. A session left untouched for a week dims automatically without disappearing. In the right sidebar, **Git → Repositories** lets you select a local repository inside a parent folder and see its branch, changes, and recent commits; **Sessions** lists the folder's recorded sessions with their date, and Git tags appear as coloured pills in History. When the terminal has focus, Tab and Shift+Tab go to OpenCode or whichever program is running.

The bottom bar shows available provider quotas and detected system resources. Background refreshes are spaced out (load 5 s, ports 10 s, Details 10 s/30 s, Git 10 s/60 s) and animations capped at 20 fps to lower CPU and GPU without changing features. The steaming cup indicates that sleep is being prevented. Click the version number to open About or check for updates. A local build can check official releases without installing them. The **Details** button stays in the upper-right; its icon shows whether the pane is hidden, right of the tabs, or left between the workspaces and tabs. Click to cycle through these three states, which are kept at the next launch. Drag the pane's inner edge to widen or narrow it, like the sidebar.

In **Git → History**, the **GitHub** button opens the selected repository from its GitHub `origin` remote, configured over HTTPS or SSH.

## Updating SheprdPK on this Mac

Check the [feature patches](patch/FEATURES.md) against the upstream base before building. For a new release, test patches individually and verify the PK interface before replacing the bundle.

From `vendor/target/pk-app/` (the `pk/app` checkout), build the app and its companions:

```sh
cargo build --locked --release -p sheprd-gpui -p sheprd-acp -p sheprd-remote-control -p sheprd-automate --features sheprd-gpui/moonframe
target=$(rustc --print host-tuple)
python3 scripts/release/fetch-herdr-core.py "$target" target/release
nearby=$(bash scripts/release/build-nearby.sh "$target")
../../../patch/update-app.sh target/release/sheprd "$nearby"
```

The script updates `~/Applications/SheprdPK.app`, backs up the old version, and relaunches the app and its remote helper without closing terminals. It then runs `patch/clean-builds.sh` to reclaim build artifacts (about 6 GB of incremental data); `debug` removes all dev artifacts while keeping the release build, `all` removes the release too. Never run `cargo clean` from `vendor/`: `vendor/target` also holds the `pk-app` and `pr-*` checkouts.

Support this project on [Ko-fi](https://ko-fi.com/pouark).
