# Credits text apps for Linux

Linux package for the Credits text apps. One install puts two programs on the machine:

- `xcr-tui-wallet` — the wallet
- `xcr-tui-node` — the node

Each program is a thin binary. Behaviour lives in the shared `xcr-tui` crate, checked out next to this repo at `../xcr-tui`, which pins `xcr-org/xcr-immutable` and `xcr-org/xcr-core` in its `Cargo.toml` (or uses sibling `../xcr-immutable` and `../xcr-core` checkouts when patched locally). You build both programs from source.

## Install

From this directory:

```sh
sh install.sh
```

The script builds `xcr-tui-wallet` and `xcr-tui-node` in release mode and copies them to `~/.local/bin` (mode `755`). Set `PREFIX` to choose another directory. The default prefix is inside your home directory, so a normal user account can install.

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
xcr-tui-wallet            # interactive wallet menu (8+ character passphrase)
xcr-tui-wallet address    # print public and private receive addresses
xcr-tui-wallet balance    # print current balance
xcr-tui-node              # interactive node menu
xcr-tui-node start        # spawn the node detached in the background
xcr-tui-node status       # print running pid or stopped
```

Closing the node window leaves the node running. End it with:

```sh
xcr-tui-node stop
```

The node pays its own wallet until you choose Pay this wallet in `xcr-tui-wallet`. Stop the node and start it again after that choice.

## Layout

| Path | Role |
| :--- | :--- |
| `crates/xcr-tui-wallet` | `xcr-tui-wallet` binary; calls `xcr_tui::wallet_main` |
| `crates/xcr-tui-node` | `xcr-tui-node` binary; calls `xcr_tui::node_main` |
| `../xcr-tui` | Shared text-app crate |
| `../xcr-immutable`, `../xcr-core` | Rules and runtime protocol checkouts (pinned by `xcr-tui`) |

## Licence

Apache-2.0.
