# tud-vpn

Gets a fresh eduVPN profile through your university's browser login and puts it in OpenVPN Connect,
replacing that university's older profiles there. Made for TU Delft; other universities with their own
eduVPN portal can be chosen during setup.

## Requirements

- macOS
- [OpenVPN Connect](https://openvpn.net/client/): `brew install --cask openvpn-connect`
- Python with TLS 1.3: `brew install python` (the one that ships with macOS is too old)
- An account with eduVPN access at your university

## Install

```sh
git clone https://github.com/DucoLam/tud-vpn.git
cd tud-vpn
./install.sh
```

This installs to `~/.local/bin`; set `BIN_DIR` for another folder. To update, run `git pull` and
`./install.sh` again.

## Choose your university

The installer asks for your university the first time. Press Enter for TU Delft, or type part of a
name and pick from the list:

```
University name or eduVPN portal URL [TU Delft]: amsterdam
```

To change it later:

```sh
tud-vpn --setup                             # asks again
tud-vpn --setup amsterdam                   # search right away
tud-vpn --setup https://uva.eduvpn.nl       # or give the portal URL
```

The names come from [eduVPN's public server list](https://disco.eduvpn.org/v2/server_list.json). Your
choice is saved in `~/.config/tud-vpn/config.json`.

## Use

```sh
tud-vpn                      # refresh your default profile
tud-vpn --list               # show the profiles you can use
tud-vpn --profile <id>       # use another profile this time
tud-vpn --clean              # only remove your university's old profiles
```

If your account has several profiles and no default yet, the first run asks which one to use. Then
connect from the OpenVPN Connect window.

## Limits

- Only profiles that support OpenVPN work. For WireGuard-only profiles, use the
  [eduVPN app](https://www.eduvpn.org/client-apps/).
- Universities that only offer eduVPN's "Secure Internet" (no portal of their own) are not supported.

## License

[MIT](LICENSE)
