#!/bin/bash

set -ouex pipefail

### Install packages

dnf5 -y install openvpn NetworkManager-openvpn

dnf5 -y install openbao openbao-vault-compat

dnf5 -y install gpsd gpsd-clients gpsd-qt

dnf5 -y install libfido2 fido2-tools pcsc-tools

dnf5 -y install pipx
pipx install git+https://github.com/Cryptnox/cryptnox-fido2-bridge.git

pipx install sslyze

# Support for Dell fingerprint readers
dnf5 -y copr enable grahamwhiteuk/libfprint-tod
dnf5 -y swap libfprint libfprint-tod
dnf5 -y install libfprint-2-tod1-broadcom libfprint-tod-selinux
dnf5 -y copr disable grahamwhiteuk/libfprint-tod

#### Example for enabling a System Unit File

systemctl enable podman.socket
