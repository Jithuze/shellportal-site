#!/bin/bash
# Puts the newest ShellPortal installer on the page: ./update.sh [path/to/shellportal_x.y.z_amd64.deb]
set -euo pipefail
cd "$(dirname "$0")"
deb="${1:-$(ls ../Terminal/dist/shellportal_*_amd64.deb | sort -V | tail -1)}"
version=$(dpkg-deb -f "$deb" Version)
cp "$deb" docs/shellportal.deb
size="$(( ($(stat -c %s "$deb") + 500000) / 1000000 )) MB"
sha=$(sha256sum "$deb" | cut -d' ' -f1)
sed -i -E "s|<!--version-->[^<]*<|<!--version-->$version<|; s|<!--size-->[^<]*<|<!--size-->$size<|; s|<!--sha-->[^<]*<|<!--sha-->$sha<|" docs/index.html
echo "ShellPortal $version, $size, $sha"
