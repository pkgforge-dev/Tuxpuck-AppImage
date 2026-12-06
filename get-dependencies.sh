#!/bin/sh

set -eu

ARCH=$(uname -m)

echo "Installing package dependencies..."
echo "---------------------------------------------------------------"
pacman -Syu --noconfirm sdl2 sdl12-compat libdecor

echo "Installing debloated packages..."
echo "---------------------------------------------------------------"
get-debloated-pkgs --add-common --prefer-nano

# libjpeg is no longer in the repos, libjpeg-turbo provides the same library
export PRE_BUILD_CMDS="sed -i \"s|'libjpeg'|'libjpeg-turbo'|\" PKGBUILD"

# Comment this out if you need an AUR package
make-aur-package tuxpuck
