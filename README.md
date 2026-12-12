# Bangladesh Student OS 1.0.0

A light Debian 13 (trixie) + LXQt live/installable system for students in Bangladesh.
Boots straight to a usable desktop ("try it first"), then installs with the Calamares graphical installer.

**The minimum requirements are:**

**1. Processor:** 64-bit (x86-64) Intel or AMD CPU. Most Sandy Bridge Pentiums are 64-bit. To check on Windows, open Settings → System → About and look for "64-bit operating system".

**2. RAM:** 2 GB (1 GB will run, but it will feel slow)

**3. Storage:** 15 GB free disk space (20 GB recommended)

**4. USB stick:** 8 GB or larger, for the installer

**5. Firmware:** BIOS or UEFI.

**Highlights**: LXQt + Openbox + Kvantum + Papirus · VLC · 7-Zip + LXQt Archiver (right-click *Compress / Extract Here*) ·
Bangla typing (Avro phonetic, Unijoy, classic Bijoy ANSI with SutonnyMJ) · LibreOffice (Qt) · qpdfview · FeatherPad · QOwnNotes · Firefox ESR ·
Geany, Python 3, Git, build-essential · offline mini-games to play while installing · `study-mode` focus tool.

## Build it (pick one)

| Way | Command / steps | When to use |
|-----|-----------------|-------------|
| **GitHub Actions** (no powerful PC needed) | Push this folder to a GitHub repo → *Actions* tab → *Build Student OS ISO* → *Run workflow* | Easiest, free |
| **Docker** (any Linux, or Windows with WSL2) | `bash build.sh --docker` | Local build without touching your system |
| **Debian/Ubuntu machine or VM** | `bash build.sh` | Classic way |
| **Cubic** (graphical) | see `docs/CUBIC.md` | If you prefer clicking over commands |

Result: `out/student-os-1.0-amd64.hybrid.iso` (+ `SHA256SUMS`). **Always test in a VM first** → `docs/TESTING.md`.
Building the ISO needs about 25 GB of free disk space, 4 GB of RAM and an internet connection. The first build takes 1–2 hours.

## Folder map

```
auto/                         build options live in auto/config (distribution, bootloaders, boot parameters)
build.sh                      one-command build: `bash build.sh` (host) or `bash build.sh --docker`
config/package-lists/         WHAT is installed (one .list.chroot file per topic)
config/includes.chroot/       FILES copied into the system (/etc, /usr, /etc/skel ...)
   usr/share/studentos/optional-packages.txt   nice-to-have packages (a missing one only warns)
config/hooks/live/            SCRIPTS run inside the system while building (default settings, fonts, Bijoy, Calamares, branding ...)
tools/                        make-branding-assets.py (images), apply-to-chroot.sh (Cubic helper)
.github/workflows/            GitHub Actions: lint + build + release
docs/                         CUBIC.md, TESTING.md
```

## The five things you will edit most

1. **Packages** → add a line to a file in `config/package-lists/` (stops the build if the name is wrong) or to
   `optional-packages.txt` (only warns).
2. **Fonts** → drop `.ttf` files into `config/includes.chroot/usr/local/share/fonts/truetype/sutonnymj/` (SutonnyMJ)
   or `.../bengali-extra/` (SolaimanLipi, Nikosh, Kalpurush).
3. **Look & default settings** → edit the text inside `config/hooks/live/0020-skel-defaults.hook.chroot` (panel, theme, icons, Bangla typing, LibreOffice) and `tools/make-branding-assets.py` (images).
4. **Blocked sites in Study Mode** → `config/includes.chroot/etc/studentos/study-mode.sites`.
5. **Your name/URLs** → the links point to `github.com/mzinan2011/student-os-1.1`. If you rename the repository, update them in `config/includes.chroot/etc/calamares/branding/studentos/branding.desc` and `config/hooks/live/0500-branding-os-release.hook.chroot`.

## Licences — please read before sharing the ISO publicly

* Debian packages keep their own licences (the ISO also contains non-free firmware).
* The **Bijoy keyboard maps and SutonnyMJ fonts** are downloaded at build time from
  <https://github.com/nazdridoy/bijoyLinux>; the files are © Mustafa Jabbar / Ananda Computers and that repository
  has no licence file. For a private school lab this is usually fine; **before publishing the ISO on the internet,
  ask the rights holder** or build without the fonts (leave the `sutonnymj` folder empty and remove the font copy from hook 0200).
* SolaimanLipi / Nikosh / Kalpurush are not bundled: add them yourself after checking each licence.
