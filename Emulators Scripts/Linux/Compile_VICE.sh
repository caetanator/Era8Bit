#! /bin/sh

##
# (c) 2024-2026 José Caetano Silva
# Licence: GPL v3
# Version: 2026-12-09
##


# --* Helpful shell commands *--
#-----------------------------------------------------------
#./configure --help
#make install --help
#sudo make uninstall
#ls -lisa /usr/share/spectrum-roms/
#-----------------------------------------------------------

# -- Setup Variables
# Install's the Linux Distro packages, necessary to compile the FUSE code
INSTALL_DEPENDENCIES=1
# Install's all the FUSE ZX Spectrum (and compatibles) computers and peripherals ROMs
INSTALL_ROM=1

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
# Install's Linux Distro packages and do an update and cleanup
if [ "$INSTALL_DEPENDENCIES" -eq 1 ];
then
  echo "\e[40m\e[1;32m# Installing Developer Tools and Libraries\e[0m"
  sudo apt-get update
  sudo apt-get install -y subversion dos2unix build-essential libtool automake autoconf pkg-config yacc byacc flex libglew-dev libevdev-dev libcurl4-openssl-dev libreadline-dev libxaw7-dev libgtkmm-3.0-dev
  sudo apt-get install -y libgtk-3-dev libaudiofile-dev libpulse-dev libsdl1.2-dev libxml2-dev libpng16-16t64 zlib1g-dev libbz2-dev libgcrypt-dev xa65 texinfo texlive-latex-base
  sudo apt-get install -y unzip p7zip-full wget
  sudo apt autoremove --purge && sudo apt clean
fi
sudo ${PAKAGE_MANAGER} build-essential 

echo "Installing VICE Emulator ROMs"
cd "`xdg-user-dir DOWNLOAD`"
wget "https://www.zimmers.net/anonftp/pub/cbm/crossplatform/emulators/VICE/vice-3.10.tar.gz"
tar xfzv "vice-3.10.tar.gz"
if [ -d /usr/lib/vice/ ]
then
  find vice-3.10/data -mindepth 1 -type d -exec sudo cp -rnv {} /usr/lib/vice/ \;
else
  sudo cp -vR vice-3.10/data/* /usr/share/vice/
fi
# /usr/share/pixmaps/*.xpm
sudo cp -v vice-3.10/data/common/S*_16.png /usr/share/icons/hicolor/16x16/apps/
sudo cp -v vice-3.10/data/common/S*_32.png /usr/share/icons/hicolor/32x32/apps/
sudo cp -v vice-3.10/data/common/S*_48.png /usr/share/icons/hicolor/48x48/apps/
sudo cp -v vice-3.10/data/common/S*_64.png /usr/share/icons/hicolor/64x64/apps/
sudo cp -v vice-3.10/data/common/S*_128.png /usr/share/icons/hicolor/128x128/apps/
sudo cp -v vice-3.10/data/common/S*_256.png /usr/share/icons/hicolor/256x256/apps/
sudo cp -v vice-3.10/data/common/S*_1024.svg /usr/share/icons/hicolor/scalable
sudo cp -v vice-3.10/data/common/D*_16.png /usr/share/icons/hicolor/16x16/apps/
sudo cp -v vice-3.10/data/common/D*_32.png /usr/share/icons/hicolor/32x32/apps/
sudo cp -v vice-3.10/data/common/D*_48.png /usr/share/icons/hicolor/48x48/apps/
sudo cp -v vice-3.10/data/common/D*_64.png /usr/share/icons/hicolor/64x64/apps/
sudo cp -v vice-3.10/data/common/D*_128.png /usr/share/icons/hicolor/128x128/apps/
sudo cp -v vice-3.10/data/common/D*_256.png /usr/share/icons/hicolor/256x256/apps/
sudo cp -v vice-3.10/data/common/D*_1024.svg /usr/share/icons/hicolor/scalable
rm -f "vice-3.10.tar.gz"
rm -r -f "vice-3.10/"
svn checkout https://svn.code.sf.net/p/vice-emu/code/trunk vice-emu-code
echo "\e[40m\e[1;32m# Building and Installing VICE Emulator + Timex FDD3000\e[0m"
cd "${LOCAL_REPO}"/vice-emu-code/vice
./autogen.sh
#./configure --enable-desktop-integration --with-audio-driver=pulseaudio --with-roms-dir=/usr/share/spectrum-roms --prefix=/usr --exec-prefix=/usr --datadir=/usr/share/fuse --includedir=/usr/include --libdir=/usr/lib
./configure --enable-desktop-files --enable-gtk3ui  --enable-pdf-docs --enable-platformdox
make
sudo make install
sudo ldconfig
make clean
cd $SCRIPT_DIR

