#!/bin/bash
# Install tud-vpn into ~/.local/bin (or $BIN_DIR). Safe to re-run to update.
set -euo pipefail

src="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/tud-vpn"
bin_dir="${BIN_DIR:-$HOME/.local/bin}"
connect="/Applications/OpenVPN Connect/OpenVPN Connect.app"

die() { echo "install: $*" >&2; exit 1; }

[ "$(uname)" = Darwin ] || die "only macOS is supported"

# macOS's own python3 has no TLS 1.3, which the eduVPN portal requires.
python=""
for candidate in /opt/homebrew/bin/python3 /usr/local/bin/python3 "$(command -v python3 || true)"; do
    if [ -x "$candidate" ] && "$candidate" -c 'import ssl, sys; sys.exit(not ssl.HAS_TLSv1_3)' 2>/dev/null; then
        python="$candidate"
        break
    fi
done
[ -n "$python" ] || die "no Python with TLS 1.3 found. Run: brew install python"

mkdir -p "$bin_dir"
tmp="$(mktemp "$bin_dir/.tud-vpn.XXXXXX")"
trap 'rm -f "$tmp"' EXIT
{ echo "#!$python"; tail -n +2 "$src"; } > "$tmp"
chmod 755 "$tmp"
"$tmp" --help > /dev/null || die "tud-vpn does not start with $python"
mv "$tmp" "$bin_dir/tud-vpn"
echo "Installed $bin_dir/tud-vpn (using $python)"

[ -d "$connect" ] || echo "Still needed: OpenVPN Connect. Run: brew install --cask openvpn-connect"
case ":$PATH:" in
    *":$bin_dir:"*) ;;
    *) echo "Still needed: add $bin_dir to your PATH, e.g. in ~/.zshrc:  export PATH=\"$bin_dir:\$PATH\"" ;;
esac

if [ -t 0 ] && [ ! -e "$HOME/.config/tud-vpn/config.json" ]; then
    "$bin_dir/tud-vpn" --setup
fi
