#!/usr/bin/env bash

set +uex

TIMESTAMP=$(date +"%d%m%y%H%M%S")

mkdir "${TIMESTAMP}" || {
  echo "Failed to create directory ${TIMESTAMP}"
  exit 1
}

echo "Taking a snapshot of pacman installed packages, and some more in ./${TIMESTAMP}..."

pacman -Qqe > "${TIMESTAMP}/pkglist.txt"
pacman -Qqen > "${TIMESTAMP}/pkglist_native.txt"
pacman -Qqem > "${TIMESTAMP}/pkglist_aur.txt"
cat /etc/fstab > "${TIMESTAMP}/fstab.txt"
systemctl list-unit-files --state=enabled > "${TIMESTAMP}/systemd_enabled.txt"
systemctl list-timers --all > "${TIMESTAMP}/systemd_timers.txt"

echo "Snapshot completed in ./${TIMESTAMP}"
