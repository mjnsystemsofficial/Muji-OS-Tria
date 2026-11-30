#!/usr/bin/env bash
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive
export LANG=C.UTF-8
export LC_ALL=C.UTF-8

[[ "$(id -u)" == 0 ]] || { echo 'Run as root inside the Debian Trixie build container.' >&2; exit 1; }
[[ -s branding/logo.png ]] || { echo 'Missing branding/logo.png.' >&2; exit 1; }
[[ -s branding/wallpaper.png ]] || { echo 'Missing branding/wallpaper.png.' >&2; exit 1; }
apt-get update
apt-get install -y --no-install-recommends live-build ca-certificates
rm -rf config
mkdir -p config/package-lists config/includes.chroot config/hooks/live config/includes.binary/boot/grub
lb config \
  --mode debian \
  --architectures amd64 \
  --distribution trixie \
  --archive-areas 'main contrib non-free non-free-firmware' \
  --binary-image iso-hybrid \
  --bootloaders 'grub-efi grub-pc' \
  --uefi-secure-boot enable \
  --debian-installer false \
  --apt-recommends true \
  --apt-indices false \
  --memtest none \
  --iso-application 'Muji OS Tria' \
  --iso-publisher 'MJN Systems' \
  --iso-volume 'MUJI_OS_TRIA' \
  --firmware-chroot true \
  --firmware-binary true \
  --cache true \
  --clean
cp -a overlay/. config/includes.chroot/
install -D -m 0644 branding/logo.png config/includes.chroot/usr/share/pixmaps/muji-os-tria-logo.png
install -D -m 0644 branding/wallpaper.png config/includes.chroot/usr/share/backgrounds/muji-os-tria/wallpaper.png
install -D -m 0644 branding/logo.png config/includes.chroot/usr/share/plymouth/themes/muji-os-tria/logo.png
install -D -m 0644 branding/wallpaper.png config/includes.chroot/usr/share/plymouth/themes/muji-os-tria/wallpaper.png
install -D -m 0644 branding/logo.png config/includes.chroot/etc/calamares/branding/muji-os-tria/logo.png
install -D -m 0644 branding/wallpaper.png config/includes.chroot/etc/calamares/branding/muji-os-tria/wallpaper.png
lb build
iso_file="$(find . -maxdepth 1 -type f -name '*.iso' -print -quit)"
test -n "$iso_file" || { echo 'No ISO output found.' >&2; exit 1; }
mv -f "$iso_file" Muji-OS-Tria.iso
sha256sum Muji-OS-Tria.iso
