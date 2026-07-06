#!/bin/bash

set -ouex pipefail

### Install packages

dnf5 -y install openvpn NetworkManager-openvpn

dnf5 -y install openbao openbao-vault-compat

dnf5 -y install gpsd gpsd-clients gpsd-qt

dnf5 -y install libfido2 fido2-tools pcsc-tools pcsc-lite-libs pcsc-lite-devel

dnf5 -y install pipx nodejs

dnf5 -y install https://web9001.nomachine.com/download/9.6/Linux/nomachine_9.6.3_1_x86_64.rpm

dnf5 -y install libcec python3-libcec libcec-devel platform

dnf5 -y install nmap nmap-ncat

dnf5 -y install tio

dnf5 -y install dotnet-sdk-8.0

dnf5 config-manager addrepo --from-repofile=https://rpm.releases.hashicorp.com/fedora/hashicorp.repo
dnf5 -y install terraform


# Support for Dell fingerprint readers
dnf5 -y copr enable grahamwhiteuk/libfprint-tod
dnf5 -y swap libfprint libfprint-tod
dnf5 -y install libfprint-2-tod1-broadcom libfprint-tod-selinux
dnf5 -y copr disable grahamwhiteuk/libfprint-tod

#### Example for enabling a System Unit File

systemctl enable podman.socket
systemctl enable pcscd.service
systemctl enable fprintd

