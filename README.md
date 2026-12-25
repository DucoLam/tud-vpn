# tud-vpn

Gets a fresh TU Delft eduVPN profile through your browser login and puts it in OpenVPN Connect,
replacing any older TU Delft profiles there.

## Requirements

- macOS
- [OpenVPN Connect](https://openvpn.net/client/): `brew install --cask openvpn-connect`
- Python with TLS 1.3: `brew install python` (the one that ships with macOS is too old)
- A TU Delft account with eduVPN access

## Install

```sh
gh repo clone DucoLam/tud-vpn
cd tud-vpn
./install.sh
```

This installs to `~/.local/bin`; set `BIN_DIR` for another folder. To update, run `git pull` and
`./install.sh` again.

## Use

```sh
tud-vpn --list               # show the profiles you can use
tud-vpn                      # refresh medewerker-defaultgw, or your only profile
tud-vpn --profile <id>       # use another profile
tud-vpn --clean              # only remove old TU Delft profiles
```

Then connect from the OpenVPN Connect window.
