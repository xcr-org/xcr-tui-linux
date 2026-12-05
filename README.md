# Credits text apps for Linux

Linux package for the Credits text apps. One install puts two programs on the machine:

- `credits-wallet` — the wallet
- `credits-node` — the node

Each program is a thin binary. Behaviour lives in the shared `xcr-tui` crate, checked out next to this repo at `../xcr-tui`. A build needs the `xcr-core` checkout at `../xcr-core`, because `xcr-tui` depends on it. You build both programs from these checkouts.

## Install

From this directory:

```sh
sh install.sh
```

The script builds `credits-wallet` and `credits-node` in release mode and copies them to `~/.local/bin` (mode `755`). Set `PREFIX` to choose another directory. The default prefix is inside your home directory, so a normal user account can install.

If `~/.local/bin` is not on `PATH`, the script appends a marked block to `~/.profile`:

```sh
# credits-tui-path
export PATH="$HOME/.local/bin:$PATH"
```

It leaves that file alone when the marker is already present. Open a new terminal after the first install so the new `PATH` is in effect.

When both release binaries are already in `target/release`, `CREDITS_SKIP_BUILD=1` skips the build.

To install and start the node:

```sh
sh install.sh --start
```

Without `--start`, the script does not start the node.

## Commands

```sh
credits-wallet
credits-node
```

Closing the node window leaves the node running. End it with:

```sh
credits-node stop
```

The node pays its own wallet until you choose Pay this wallet in `credits-wallet`. Stop the node and start it again after that choice.

## Layout

| Path | Role |
| :--- | :--- |
| `crates/credits-wallet` | `credits-wallet` binary; calls `xcr_tui::wallet_main` |
| `crates/credits-node` | `credits-node` binary; calls `xcr_tui::node_main` |
| `../xcr-tui` | Shared text-app crate |
| `../xcr-core` | Protocol checkout required by `xcr-tui` |

## Licence

Apache-2.0.
