#!/usr/bin/env bash

# Tell this script to exit if there are any errors.
# You should have this in every custom script, to ensure that your completed
# builds actually ran successfully without any errors!
set -oue pipefail

echo "--- Installing zellij binary package from tar download ---"

bin=zellij
url=https://github.com/zellij-org/zellij/releases/latest/download/zellij-x86_64-unknown-linux-gnu.tar.gz
echo "Installing: ${bin}"
cd /tmp
wget $url
tar xvf $bin*
mv $bin /usr/local/bin/
chmod +x /usr/local/bin/$bin
cd /

echo "---"
