# Testing checklist (do this before sharing the ISO)

Test in a virtual machine, on a spare computer, or on a spare disk. The installer erases the disk you choose.

## 1. Create the test setup
* **VirtualBox / GNOME Boxes / virt-manager / QEMU**: 2 to 4 GB RAM, 2 CPUs, 30 GB disk, attach the ISO.
  A 64-bit guest needs CPU virtualization (Intel VT-x / AMD-V) turned on in the BIOS.
* Test **both** boot modes if you can: BIOS (default) and UEFI (VirtualBox: *Settings -> System -> Enable EFI*).
* Real PC: write the ISO to a USB stick (Rufus in DD mode, balenaEtcher or Ventoy) and boot from it.

## 2. Live session
- [ ] The boot menu appears; the first entry boots to the LXQt desktop **without a password prompt**
- [ ] The wallpaper says **BD Student OS 1.0.0** and shows the credit line
- [ ] **Dark mode:** panel, file manager, Writer, Firefox, VLC and settings windows are dark
- [ ] The panel menu button shows the Student OS logo (not the LXQt bird)
- [ ] The panel has Firefox, Files, Writer, Terminal and Study Mode; the desktop has **Install Bangladesh Student OS 1.0.0**
- [ ] **No games** anywhere in the menu or on the desktop
- [ ] **GIMP** opens from the menu (Graphics) and can open a `.png`/`.jpg`
- [ ] **Thonny** opens, is dark, and runs `print("hello")`; Geany is not installed
- [ ] Wi-Fi/Ethernet icon in the tray; sound works
- [ ] VLC plays a file; double-clicking a `.mp4` or `.mp3` opens VLC
- [ ] Right-click a folder -> **Compress...**; right-click a `.zip`, `.7z` or `.rar` -> **Extract Here**
- [ ] `fc-list | grep -i sutonny` shows SutonnyMJ
- [ ] Typing: open FeatherPad, press **Ctrl+Space**, type `ami` in Avro Phonetic and get the Bangla word; `ibus list-engine | grep -i bijoy` lists Bijoy
- [ ] Writer: choose font **SutonnyMJ**, pick **Bijoy Classic** from the tray icon, and type
- [ ] Terminal: `study-mode on`, then `study-mode status` says ON, then `study-mode off`
- [ ] `cat /etc/os-release` says **Bangladesh Student OS 1.0.0**
- [ ] `free -h`: write down the "used" memory (idle RAM) for the documentation

## 3. Install
- [ ] Double-click **Install Bangladesh Student OS 1.0.0**: Calamares opens with the Student OS logo and sidebar
- [ ] The welcome picture says **Bangladesh Student OS 1.0.0**; the slideshow ends with the credit slide
- [ ] Choose "Erase disk" on the TEST disk and finish the pages
- [ ] The installation ends with "Restart now" (no red error)
- [ ] Reboot without the USB stick: the GRUB entry says **Bangladesh Student OS**, then the login screen appears
- [ ] Installed system: `grep -c non-free /etc/apt/sources.list` is 1 or more, `sudo apt update` works, dark mode, Bangla typing and `study-mode status` work
- [ ] `cat /usr/share/doc/studentos/CREDITS.txt` shows the credit

## 4. If something fails
* Build problems: search `build.log` (or the failed step on GitHub Actions) for `E:` and `W:`.
* Installer problems: in the live session run `sudo cp /root/.cache/calamares/session.log ~/` and read or send that file.
