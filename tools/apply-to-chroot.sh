#!/usr/bin/env bash
# ---------------------------------------------------------------------------
# Apply the Student OS configuration to an EXISTING Debian 13 root file system.
# Use it from the chroot terminal of Cubic (see docs/CUBIC.md) or inside any
# `debootstrap`/`chroot` of Debian trixie. It does the same work as live-build:
#   1. all components in apt sources   2. install package lists + optional packages
#   3. copy config/includes.chroot to /   4. run config/hooks/live/*.hook.chroot in order
# Run as root, from the project folder that you copied into the chroot:
#     cd /root/student-os && ./tools/apply-to-chroot.sh
# ---------------------------------------------------------------------------
set -euo pipefail
[[ $EUID -eq 0 ]] || { echo "Run as root."; exit 1; }
cd "$(dirname "${BASH_SOURCE[0]}")/.."
export DEBIAN_FRONTEND=noninteractive

echo ">> 1/5 apt sources (main contrib non-free non-free-firmware)"
rm -f /etc/apt/sources.list.d/debian.sources
cat > /etc/apt/sources.list <<APT
deb http://deb.debian.org/debian trixie main contrib non-free non-free-firmware
deb http://deb.debian.org/debian trixie-updates main contrib non-free non-free-firmware
deb http://security.debian.org/debian-security trixie-security main contrib non-free non-free-firmware
APT
apt-get update

echo ">> 2/5 package lists"
mapfile -t pkgs < <(cat config/package-lists/*.list.chroot | sed -E 's/#.*//; s/[[:space:]]+//g' | grep -v '^$' | sort -u)
apt-get install -y "${pkgs[@]}"

echo ">> 3/5 copy includes.chroot -> /"
cp -a config/includes.chroot/. /

echo ">> 4/5 hooks"
for hook in config/hooks/live/*.hook.chroot; do
	echo "---- $(basename "$hook")"
	bash "$hook"
done

echo ">> 5/5 cleanup"
apt-get clean
echo "Done. Now continue in Cubic (click Next to pick kernel, compression and generate the ISO)."
