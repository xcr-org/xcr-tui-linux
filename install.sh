#!/bin/sh
# Install xcr-tui-wallet and xcr-tui-node for the current user.
# The default prefix is $HOME/.local/bin, so a normal account can install.
set -eu

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$script_dir"

wallet_src="$script_dir/target/release/xcr-tui-wallet"
node_src="$script_dir/target/release/xcr-tui-node"
prefix="${PREFIX:-$HOME/.local/bin}"

if [ "${CREDITS_SKIP_BUILD:-}" = "1" ] && [ -f "$wallet_src" ] && [ -f "$node_src" ]; then
    :
else
    cargo build --release -p xcr-tui-wallet -p xcr-tui-node
fi

mkdir -p "$prefix"
cp "$wallet_src" "$prefix/.xcr-tui-wallet.tmp.$$"
cp "$node_src" "$prefix/.xcr-tui-node.tmp.$$"
chmod 755 "$prefix/.xcr-tui-wallet.tmp.$$" "$prefix/.xcr-tui-node.tmp.$$"
mv -f "$prefix/.xcr-tui-wallet.tmp.$$" "$prefix/xcr-tui-wallet"
mv -f "$prefix/.xcr-tui-node.tmp.$$" "$prefix/xcr-tui-node"
rm -f "$prefix/credits-wallet" "$prefix/credits-node"

norm_prefix="${prefix%/}"
on_path=0
old_ifs=$IFS
IFS=:
set -f
for dir in ${PATH:-}; do
    if [ "${dir%/}" = "$norm_prefix" ]; then
        on_path=1
        break
    fi
done
set +f
IFS=$old_ifs

if [ "$on_path" -eq 0 ]; then
    case "$norm_prefix" in
        *[\'\"\\\$\`\;\|\&\<\>[:cntrl:]]*)
            printf '%s\n' "Note: add ${prefix} to your PATH manually."
            ;;
        *)
            profile="$HOME/.profile"
            if [ -f "$profile" ] && grep -F "# credits-tui-path" "$profile" >/dev/null 2>&1; then
                :
            elif [ -s "$profile" ]; then
                printf '\n# credits-tui-path\nexport PATH="%s:$PATH"\n' "$norm_prefix" >> "$profile"
            else
                printf '# credits-tui-path\nexport PATH="%s:$PATH"\n' "$norm_prefix" >> "$profile"
            fi
            ;;
    esac
fi

printf '%s\n' "Installed xcr-tui-wallet and xcr-tui-node into ${prefix}."
printf '%s\n' "xcr-tui-node keeps running after the terminal closes."
printf '%s\n' "End it with: xcr-tui-node stop"

do_start=0
for arg in "$@"; do
    if [ "$arg" = "--start" ]; then
        do_start=1
    fi
done

if [ "$do_start" -eq 1 ]; then
    PATH="${prefix}:${PATH:-}"
    export PATH
    xcr-tui-node start
fi
