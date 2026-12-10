#! /bin/sh

##
# (c) 2026 José Caetano Silva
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
# Download and compile the "TIMEX FDD 3000 Emulator" extension code for FUSE
ADD_FDD3000_EXT=1
# Uninstall's the old versions of FUSE's libSpectrum, Emulator and Utils
UNINSTALL_OLD_BIN=1
# Removes's the old application executables and libraries of FUSE's libSpectrum, Emulator and Utils
REMOVE_OLD_BIN=0
# Use an old version of "FUSE libSpectrum" on SourceForge GIT repository
USE_LIB_FUSE_GIT_VER=0
# Use an old version of "FUSE Emulator" on SourceForge GIT repository
USE_FUSE_GIT_VER=0
# Use an old version of "TIMEX FDD 3000 Emulator" extension for "FUSE Emulator" on SourceForge files
USE_FDD3000_GIT_VER=0
# Compiles and Installs the sources of FUSE's libSpectrum, Emulator and Utils
COMPILE_SOURCES=1

# TODO: Change the paths and versions for yours needs
#-----------------------------------------------------------
# The directory where the GIT sources will be stored
LOCAL_REPO=~/Source\ Code/Repositories/GIT/Others/fuse-emulator
# The directory where the extra ZX Spectrum (and compatibles) computers and peripherals ROMs are stored
LOCAL_ROMS=~/Emulators/Sinclair/Instalation\ Programs/ROMs
# FUSE libSpectrum last version
LIB_FUSE_VER=1.9.0
# FUSE Emulator last version
FUSE_VER=1.10.2
# TIMEX FDD 3000 Emulator last version
FDD3000_VER=0.2.1.1
#-----------------------------------------------------------

# Get this script path
SCRIPT_PATH=$(pwd)
# Change the current directory to this script path
cd "$SCRIPT_PATH"

# Do the parameters parsing
for arg in "$@"; do
  case $arg in
    -nd)
      INSTALL_DEPENDENCIES=0
      ;;
    -nr)
      INSTALL_ROM=0
      ;;
    -nu)
      UNINSTALL_OLD_BIN=0
      ;;
    -rb)
      REMOVE_OLD_BIN=1
      ;;
    -nf)
      ADD_FDD3000_EXT=0
      ;;
    -nc)
      COMPILE_SOURCES=0
      ;;
    -lv)
      USE_LIB_FUSE_GIT_VER=1
      shift
      LIB_FUSE_VER="$1"
      ;;
    -fv)
      USE_FUSE_GIT_VER=1
      shift
      FUSE_VER="$1"
      ;;
    -dv)
      USE_FDD3000_GIT_VER=1
      shift
      FDD3000_VER="$1"
      ;;
    -h|--help)
      echo ""
      echo "Usage:"
      echo "  ${0##*/} [-nd] [-nr] [-nc] [-nu] [-rb] [-lv VERSION] [-fv VERSION] [-dv VERSION]"
      echo "  ${0##*/} -h | --help"
      echo "Options:"
      echo "  -h | --help : Print this message and exits"
      echo "  -nd : Does not install the build tools and libraries dependencies by FUSE"
      echo "  -nr : Does not install the extra ROM's of the ZX Spectrum (and compatibles)"
      echo "  -nf : Does not add the \"TIMEX FDD 3000 Emulator\" extension code for FUSE"
      echo "  -nu : Does not uninstall old versions of FUSE libSpectrum, Utils and Emulator"
      echo "  -nc : Does not compile or install FUSE libSpectrum, Utils and Emulator"
      echo "  -rb : Removes old app versions of FUSE libSpectrum, Utils and Emulator"
      echo "  -lv : Uses \"FUSE libSpectrum\" VERSION on SourceForge GIT repository"
      echo "  -fv : Uses \"FUSE Emulator\" VERSION on SourceForge GIT repository"
      echo "  -dv : Uses \"FDD 3000 Emulator\" VERSION on SourceForge repository"
      exit 0
      ;;
    *)
      echo "  ## Invalid Option/Parameter: $arg" >&2
      echo "  ## Run ${0##*/} -h for help." >&2
      exit 1
      ;;
  esac
  shift
done
# Install's Linux Distro packages and do an update and cleanup
if [ "$INSTALL_DEPENDENCIES" -eq 1 ];
then
  echo "\e[40m\e[1;32m# Installing Developer Tools and Libraries\e[0m"
  sudo apt-get update
  sudo apt-get install -y git build-essential libtool automake autoconf pkg-config yacc byacc flex
  sudo apt-get install -y pkg-config libgtk-3-dev libaudiofile-dev libpulse-dev libsdl1.2-dev libxml2-dev libpng-dev zlib1g-dev libbz2-dev libgcrypt-dev 
  sudo apt-get install -y unzip p7zip-full wget
  sudo apt-get install -y spectrum-roms
  sudo apt autoremove --purge && sudo apt clean
fi
# Install's all extra ROMs for ZX Spectrum computers (and compatibles) and peripherals in FUSE.
if [ "$INSTALL_ROM" -eq 1 ];
then
  echo "\e[40m\e[1;32m# Installing FUSE Emulator ROMs\e[0m"
  cd "`xdg-user-dir DOWNLOAD`"
  wget -c -nv "https://sourceforge.net/projects/fuse-emulator/files/fuse/${FUSE_VER}/fuse-${FUSE_VER}-win32.zip"
  unzip -o "fuse-${FUSE_VER}-win32.zip" -d "fuse-${FUSE_VER}-win32"
  wget -c -nv "https://sourceforge.net/projects/fdd3000e/files/v_0.2.1/fuse-${FUSE_VER}-fdd3000-${FDD3000_VER}-win64.7z"
  7z x -aoa "fuse-${FUSE_VER}-fdd3000-${FDD3000_VER}-win64.7z" -o"fuse-${FUSE_VER}-fdd3000-${FDD3000_VER}-win64"
  cp -f  -v "fuse-${FUSE_VER}-fdd3000-${FDD3000_VER}-win64/fuse-${FUSE_VER}-fdd3000/roms/fdd3"* fuse-${FUSE_VER}-win32/roms/
  if [ -d "${LOCAL_ROMS}" ]
  then
    cp -f -v "${LOCAL_ROMS}"/* fuse-${FUSE_VER}-win32/roms/
  fi
  if [ -d /usr/share/spectrum-roms/ ]
  then
    sudo cp -v fuse-${FUSE_VER}-win32/roms/* /usr/share/spectrum-roms/
  else
    sudo cp -v fuse-${FUSE_VER}-win32/roms/* /usr/lib/spectrum-roms/
  fi
  rm -f "fuse-${FUSE_VER}-win32.zip"
  rm -r -f "fuse-${FUSE_VER}-win32/"
  rm -f "fuse-${FUSE_VER}-fdd3000-${FDD3000_VER}-win64.7z"
  rm -r -f "fuse-${FUSE_VER}-fdd3000-${FDD3000_VER}-win64/"
  cd "$SCRIPT_PATH"
fi

if [ "$UNINSTALL_OLD_BIN" -eq 1 ];
then
  echo "\e[40m\e[1;32m# Removing Old FUSE libSpectrum, Utils and Emulator\e[0m"
  if [ -d "${LOCAL_REPO}"/fuse-utils ]
  then
    cd "${LOCAL_REPO}"/fuse-utils
    sudo make uninstall
    cd "${LOCAL_REPO}"
    rm -r -f "${LOCAL_REPO}"/fuse-utils/
    if [ "$REMOVE_OLD_BIN" -eq 1 ];
    then
      sudo rm -f /usr/local/bin/audio2tape
      sudo rm -f /usr/local/bin/createhdf
      sudo rm -f /usr/local/bin/fmfconv
      sudo rm -f /usr/local/bin/listbasic
      sudo rm -f /usr/local/bin/mdrlist
      sudo rm -f /usr/local/bin/profile2map
      sudo rm -f /usr/local/bin/raw2hdf
      sudo rm -f /usr/local/bin/rzxcheck
      sudo rm -f /usr/local/bin/rzxdump
      sudo rm -f /usr/local/bin/rzxtool
      sudo rm -f /usr/local/bin/scl2trd
      sudo rm -f /usr/local/bin/snap2tzx
      sudo rm -f /usr/local/bin/snapconv
      sudo rm -f /usr/local/bin/snapdump
      sudo rm -f /usr/local/bin/tape2pulses
      sudo rm -f /usr/local/bin/tape2wav
      sudo rm -f /usr/local/bin/tapeconv
      sudo rm -f /usr/local/bin/tzxlist
    fi
  fi
  if [ -d "${LOCAL_REPO}"/fuse ]
  then
    cd "${LOCAL_REPO}"/fuse
    sudo make uninstall
    cd "${LOCAL_REPO}"
    rm -r -f "${LOCAL_REPO}"/fuse/
    if [ "$REMOVE_OLD_BIN" -eq 1 ];
    then
      sudo rm -f /usr/local/bin/fuse
      sudo rm -f /usr/local/bin/fuse-gtk
      sudo rm -f /usr/local/bin/fuse-sdl
    fi
  fi
  if [ -d "${LOCAL_REPO}"/libspectrum ]
  then
    cd "${LOCAL_REPO}"/libspectrum
    sudo make uninstall
    cd "${LOCAL_REPO}"
    rm -r -f "${LOCAL_REPO}"/libspectrum/
    if [ "$REMOVE_OLD_BIN" -eq 1 ];
    then
      sudo rm -f /usr/local/lib/libspectrum.*
    fi
  fi
  cd "$SCRIPT_PATH"
fi
# GIT Clonning libSpectrum, FUSE Utils and FUSE Emulator
echo "\e[40m\e[1;32m# GIT cloning libSpectrum, FUSE Emulator and FUSE Utils\e[0m"
if ! [ -d "${LOCAL_REPO}" ]
then
  mkdir "${LOCAL_REPO}"
fi
cd "${LOCAL_REPO}"
if [ "$USE_LIB_FUSE_GIT_VER" -eq 1 ];
then
  git clone --branch fuse-${LIB_FUSE_VER} https://git.code.sf.net/p/fuse-emulator/libspectrum libspectrum
else
  git clone https://git.code.sf.net/p/fuse-emulator/libspectrum libspectrum
fi
git clone https://git.code.sf.net/p/fuse-emulator/fuse-utils fuse-utils
if [ "$USE_FUSE_GIT_VER" -eq 1 ];
then
  git clone --branch fuse-${FUSE_VER} https://git.code.sf.net/p/fuse-emulator/fuse fuse
else
  git clone https://git.code.sf.net/p/fuse-emulator/fuse fuse
fi
# Download's' and applies the "Timex FDD 3000 Emulator" extension patch for "FUSE Emulator"
if [ "$ADD_FDD3000_EXT" -eq 1 ];
then
  echo "\e[40m\e[1;32m# Downloading \"Timex FDD 3000 Emulator\" extension\ patch for \"FUSE Emulator\"\e[0m"
  cd "${LOCAL_REPO}"/fuse
  wget -c -nv "https://sourceforge.net/projects/fdd3000e/files/v_0.2.1/fuse-${FUSE_VER}-fdd3000-${FDD3000_VER}.diff"
  echo "\e[40m\e[1;32m# Patching FUSE Emulator with Timex FDD3000 Emulator\e[0m"
  patch -p1 -f -i fuse-${FUSE_VER}-fdd3000-${FDD3000_VER}.diff
fi
# Exit program without error, if no compilation and installation requiered
if [ "$COMPILE_SOURCES" -eq 0 ];
then
  exit 0
fi

echo "\e[40m\e[1;32m# Building and Installing libSpectrum\e[0m"
cd "${LOCAL_REPO}"/libspectrum
./autogen.sh
#./configure --prefix=/usr --exec-prefix=/usr --includedir=/usr/include --libdir=/usr/lib
./configure
make
sudo make install
sudo ldconfig
make clean

echo "\e[40m\e[1;32m# Building and Installing FUSE Utils\e[0m"
cd "${LOCAL_REPO}"/fuse-utils
./autogen.sh
#./configure --prefix=/usr/ --exec-prefix=/usr/ --includedir=/usr/include --libdir=/usr/lib
./configure
make
sudo make install
make clean

echo "\e[40m\e[1;32m# Building and Installing FUSE Emulator + Timex FDD3000 Emulator\e[0m"
cd "${LOCAL_REPO}"/fuse
./autogen.sh
#./configure --enable-desktop-integration --with-audio-driver=pulseaudio --with-roms-dir=/usr/share/spectrum-roms --prefix=/usr --exec-prefix=/usr --datadir=/usr/share/fuse --includedir=/usr/include --libdir=/usr/lib
./configure --enable-desktop-integration --with-audio-driver=pulseaudio --with-roms-dir=/usr/share/spectrum-roms
make
sudo make install
sudo ldconfig
make clean
sudo rm -f /usr/local/share/fuse/*.rom

