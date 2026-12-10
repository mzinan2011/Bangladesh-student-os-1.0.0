# Alternative: build with Cubic (graphical)

Cubic (*Custom Ubuntu ISO Creator*) unpacks an existing live ISO, gives you a terminal inside it, and repacks it.
Here we start from the **official Debian 13 LXQt live ISO** (it already contains LXQt + Calamares) and apply the
same configuration that live-build uses — through `tools/apply-to-chroot.sh`.

> Differences from the live-build route: the result starts from Debian's official image (so the boot menu and
> the base package set are Debian's), and Cubic builds are harder to reproduce. Prefer live-build / GitHub Actions
> for the "real" releases; use Cubic to experiment quickly.

## What you need
* A computer or VM with **Ubuntu 22.04/24.04** (Cubic's PPA targets Ubuntu), 40 GB free disk, internet.
* The official ISO `debian-live-13.x.x-amd64-lxqt.iso` from <https://www.debian.org/CD/live/> (the LXQt flavour).
* This project folder (zip it or use `git clone`).

## Steps
1. Install Cubic:
   ```bash
   sudo apt-add-repository universe
   sudo apt-add-repository ppa:cubic-wizard/release
   sudo apt update && sudo apt install --no-install-recommends cubic
   ```
2. Start Cubic → choose an empty **project folder** → *Next*.
3. Select the Debian LXQt ISO as *Original disk*. Set custom name/volume: `Student OS 1.0`, filename
   `student-os-1.0-amd64.iso`. *Next* (Cubic extracts the file system — a few minutes).
4. Cubic opens a **terminal inside the image**. Copy the project folder into it (drag the folder onto the terminal
   window; it lands in `/root/`), then run:
   ```bash
   cd /root/student-os
   chmod +x tools/apply-to-chroot.sh config/hooks/live/*.hook.chroot
   ./tools/apply-to-chroot.sh 2>&1 | tee /root/apply.log
   ```
   It installs the packages, copies `config/includes.chroot` to `/`, and runs all hooks (fonts, Bijoy from GitHub,
   QOwnNotes repo, branding, Calamares wiring, offline GRUB packages ...).
5. Check `/root/apply.log` for lines starting with `E:` (errors) or `W:` (warnings), then **delete** the copied project
   folder from `/root` so it does not end up on the ISO.
6. Click *Next* until **Compression**; choose `xz` (smallest) → *Generate*.
7. Test the resulting ISO in a VM — `docs/TESTING.md`.

## Notes
* The official live image uses the default live user `user` (password `live`); Student OS' autologin fallback reads the
  user name from the kernel command line, so it works with either name.
* If Cubic complains that the ISO is not Ubuntu-based, update Cubic (recent releases accept Debian live ISOs) or use
  the live-build route instead.
