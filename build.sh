#!/usr/bin/env bash
# ---------------------------------------------------------------------------
# Student OS 1.0 - one-command ISO build
#
#   bash build.sh         build on this machine (must be Debian 12/13 or Ubuntu 22.04+; needs sudo)
#   bash build.sh --docker   build inside a throw-away Debian 13 container (works on any Linux with Docker)
#
# Result: out/student-os-1.0-amd64.hybrid.iso  (+ .sha256)
# ---------------------------------------------------------------------------
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

if [[ "${1:-}" == "--docker" ]]; then
	command -v docker >/dev/null || { echo "Docker is not installed."; exit 1; }
	exec docker run --rm --privileged -v "$PWD":/build -w /build \
		-e STUDENTOS_MIRROR -e STUDENTOS_SQUASHFS \
		debian:trixie bash -c 'apt-get update && apt-get install -y sudo && bash ./build.sh'
fi

if [[ $EUID -ne 0 ]]; then
	echo ">> Re-running with sudo (live-build needs root)..."
	exec sudo -E bash "$0" "$@"
fi

echo ">> [1/5] Installing build tools"
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y live-build debootstrap squashfs-tools xorriso mtools dosfstools \
	syslinux syslinux-common syslinux-utils isolinux \
	grub-pc-bin grub-efi-amd64-bin grub-efi-amd64-signed shim-signed \
	ca-certificates gnupg git cpio rsync zstd xz-utils

echo ">> [2/5] Fixing file permissions (zip/Windows can lose the 'executable' bit)"
chmod +x auto/config auto/build auto/clean build.sh tools/*.sh 2>/dev/null || true
chmod +x config/hooks/live/*.hook.chroot
chmod +x config/includes.chroot/usr/local/bin/* config/includes.chroot/usr/local/lib/studentos/* \
	config/includes.chroot/usr/sbin/* 2>/dev/null || true

echo ">> [3/5] Cleaning previous build"
lb clean --purge >/dev/null 2>&1 || true

echo ">> [4/5] Configuring + building (30-90 minutes the first time)"
lb config
lb build

echo ">> [5/5] Collecting result"
mkdir -p out
shopt -s nullglob
isos=(./*.iso)
[[ ${#isos[@]} -gt 0 ]] || { echo "No ISO produced - check build.log"; exit 1; }
for f in "${isos[@]}"; do mv -v "$f" out/; done
( cd out && sha256sum ./*.iso | tee SHA256SUMS )
echo ">> DONE. Test it in a virtual machine first (see docs/TESTING.md)."
