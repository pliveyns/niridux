#!/usr/bin/env bash

set -oue pipefail

# Netbird binary install from github
latest_version=$(curl -s https://api.github.com/repos/netbirdio/netbird/releases/latest | grep tag_name | cut -d'"' -f4 | tr -d [:alpha:])
rpmkeys --import https://pkgs.netbird.io/yum/repodata/repomd.xml.key
curl -L -o ./netbird_${latest_version}.tar.gz https://github.com/netbirdio/netbird/releases/download/v${latest_version}/netbird_${latest_version}_linux_amd64.tar.gz
tar xzf ./netbird_${latest_version}.tar.gz
mv netbird /usr/bin/netbird
chmod +x /usr/bin/netbird

# Netbird UI
rpm --install --nosignature --nodeps https://github.com/netbirdio/netbird/releases/download/v${latest_version}/netbird-ui_${latest_version}_linux_amd64.rpm

netbird service install || true
netbird service start || true
