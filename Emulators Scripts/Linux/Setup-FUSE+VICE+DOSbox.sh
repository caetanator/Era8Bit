#! /bin/sh

##
# (c) 2025-2026 José Caetano Silva
# Licence: GPL v3
# Version: 2026-12-04
##

trim() {
  local var="$*"
  # Remove leading whitespace characters
  var="${var#"${var%%[![:space:]]*}"}"
  # Remove trailing whitespace characters
  var="${var%"${var##*[![:space:]]}"}"
  printf '%s' "$var"
}

escape() {
  local var="$*"
  # Escape backslashes characters
  var="${var//\\/\\\\}"
  # Escape double-quotes characters
  var="${var//\"/\\\"}"
  # Escape spaces characters
  var="${var// /\\ }"
  printf '%s' "$var"
}

escapePath() {
  local var="$*"
  # Escape backslashes characters
  var="${var//\\/\\\\}"
  # Escape slashes characters
  #var="${var//\//\\\/}"
  # Escape double-quotes characters
  var="${var//\"/\”}"
  printf '%s' "$var"
}

escapeCSV() {
  local var="$*"
  # Escape double-quotes characters
  var="${var//\"\"/\”}"
  printf '%s' "$var"
}

# Get the current script folder path
SCRIPT_DIR=$(pwd)

# Create desktop shortcuts/links
echo "Creating desktop shortcuts/links"
./MakeDesktopLinks.sh

# Get the pakage manager for the system
echo "Uppdating the pakage manager for the system"
if [ -x "$(command -v apt-get)" ]
then
  # Debian, UBUNTU, Mint systems
  PAKAGE_MANAGER="apt-get -y install"
  sudo apt-get -y update
elif [ -x "$(command -v apt)" ]
then
  # Debian, UBUNTU, Mint systems
  PAKAGE_MANAGER="apt -y install"
  sudo apt -y update
elif [ -x "$(command -v dnf)" ]
then
  # Red Hat, Fedora, CentOS systems
  PAKAGE_MANAGER="dnf install"
elif [ -x "$(command -v yum)" ]
then
  # Red Hat, Fedora, CentOS systems
  PAKAGE_MANAGER="yum install"
elif [ -x "$(command -v zypper)" ]
then
  # SuSE systems
  PAKAGE_MANAGER="zypper --auto-agree-with-licenses install"
  sudo zypper --auto-agree-with-licenses patch
elif [ -x "$(command -v pacman)" ]
then
  # Arch systems
  PAKAGE_MANAGER="pacman --noconfirm -S"
elif [ -x "$(command -v emerge)" ]
then
  # Gentoo systems
  PAKAGE_MANAGER="emerge install"
elif [ -x "$(command -v apk)" ]
then
  # Alpine systems
  PAKAGE_MANAGER="apk --no-cache add"
else
  echo "ERROR: pakage manager not found"
fi
# Installing pakages
echo "Installing FUSE Emulator"
sudo ${PAKAGE_MANAGER} fuse-emulator-gtk
sudo ${PAKAGE_MANAGER} fuse-emulator-utils
sudo ${PAKAGE_MANAGER} spectrum-roms
cd "`xdg-user-dir DOWNLOAD`"
wget "https://sourceforge.net/projects/fuse-emulator/files/fuse/1.10.1/fuse-1.10.1-win32.zip"
unzip "fuse-1.10.1-win32.zip" -d "fuse-1.10.1-win32"
if [ -d /usr/share/spectrum-roms/ ]
then
  sudo cp -vR fuse-1.10.1-win32/roms/* /usr/share/spectrum-roms/
else
  sudo cp -vR fuse-1.10.1-win32/roms/* /usr/lib/spectrum-roms/
fi
rm "fuse-1.10.1-win32.zip"
rm -r "fuse-1.10.1-win32/"
echo "Installing VICE Emulator"
sudo ${PAKAGE_MANAGER} libpng16-16t64
sudo ${PAKAGE_MANAGER} vice_3.9+dfsg-1_amd64
sudo ${PAKAGE_MANAGER} vice
cd "`xdg-user-dir DOWNLOAD`"
wget "https://www.zimmers.net/anonftp/pub/cbm/crossplatform/emulators/VICE/vice-3.9.tar.gz"
tar xfzv "vice-3.9.tar.gz"
if [ -d /usr/lib/vice/ ]
then
  sudo cp -vR vice-3.9/data/* /usr/lib/vice/
else
  sudo cp -vR vice-3.9/data/* /usr/share/vice/
fi
# /usr/share/pixmaps/*.xpm
sudo cp -v vice-3.9/data/common/S*_16.png /usr/share/icons/hicolor/16x16/apps/
sudo cp -v vice-3.9/data/common/S*_32.png /usr/share/icons/hicolor/32x32/apps/
sudo cp -v vice-3.9/data/common/S*_48.png /usr/share/icons/hicolor/48x48/apps/
sudo cp -v vice-3.9/data/common/S*_64.png /usr/share/icons/hicolor/64x64/apps/
sudo cp -v vice-3.9/data/common/S*_128.png /usr/share/icons/hicolor/128x128/apps/
sudo cp -v vice-3.9/data/common/S*_256.png /usr/share/icons/hicolor/256x256/apps/
sudo cp -v vice-3.9/data/common/S*_1024.svg /usr/share/icons/hicolor/scalable
sudo cp -v vice-3.9/data/common/D*_16.png /usr/share/icons/hicolor/16x16/apps/
sudo cp -v vice-3.9/data/common/D*_32.png /usr/share/icons/hicolor/32x32/apps/
sudo cp -v vice-3.9/data/common/D*_48.png /usr/share/icons/hicolor/48x48/apps/
sudo cp -v vice-3.9/data/common/D*_64.png /usr/share/icons/hicolor/64x64/apps/
sudo cp -v vice-3.9/data/common/D*_128.png /usr/share/icons/hicolor/128x128/apps/
sudo cp -v vice-3.9/data/common/D*_256.png /usr/share/icons/hicolor/256x256/apps/
sudo cp -v vice-3.9/data/common/D*_1024.svg /usr/share/icons/hicolor/scalable
rm "vice-3.9.tar.gz"
rm -r "vice-3.9/"
cd $SCRIPT_DIR
echo "Installing DOSBox Emulator"
sudo ${PAKAGE_MANAGER} dosbox

#read -n1 -r -s -p "Press any key to continue..." ; echo

