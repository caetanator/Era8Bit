#! /bin/bash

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

# Create directories
mkdir -p ./Desktop\ Links/Emulators/{Commodore,Sinclair,MS-DOS/{Games,Educational,Demos}}
mkdir -p ./Desktop\ Links/Emulators/{Commodore,Sinclair,MS-DOS}/Games/{XXX\ -\ Adults,Adventures}
cp -f "./../Download Links.txt" "./Desktop Links/Emulators/"
HEADER_LINES=1
while IFS=",", read -r -a ARRAY_ROW_COL
do
  # Ignore all empty lines
  if [[ ${#ARRAY_ROW_COL[@]} -gt 0 ]]
  then
    if ((HEADER_LINES))
    then
      # Ignore the header
      ((HEADER_LINES--))
    else
      # Remove all leading and trailing spaces
      for(( c=0; c<${#ARRAY_ROW_COL[@]};c++ ))
      do
        ARRAY_ROW_COL[c]=$(escapeCSV $(trim ${ARRAY_ROW_COL[c]}))
      done
      # Parse the data
      case "${ARRAY_ROW_COL[4]}" in
        "Game")
          TYPE="/Games" ;;

        "Game-X")
          TYPE="/Games/XXX - Adults" ;;

        "Adventure")
          TYPE="/Games/Adventures" ;;

        "Link")
          TYPE="Link" ;;

        "Emulator")
          TYPE="" ;;

        *)
          echo "ERROR: Unknown program type: ${ARRAY_ROW_COL[4]}" ;;
      esac
      if [[ "${TYPE}" == "" ]]
      then
        NAME="${ARRAY_ROW_COL[0]} ${ARRAY_ROW_COL[8]}"
        NAME="$(trim $NAME)"
        NAME_PT="${ARRAY_ROW_COL[0]} ${ARRAY_ROW_COL[9]}"
        NAME_PT="$(trim $NAME_PT)"
        COMMENT="«${NAME}» ${ARRAY_ROW_COL[4],,}"
        COMMENT_PT="${ARRAY_ROW_COL[5]} de «${NAME_PT}»"
      else
        case "${ARRAY_ROW_COL[2]}" in
          "Link")
            NAME="${ARRAY_ROW_COL[8]}"
            NAME="$(trim $NAME)"
            NAME_PT="${ARRAY_ROW_COL[9]}"
            NAME_PT="$(trim $NAME_PT)"
            COMMENT="${NAME}"
            COMMENT_PT="${NAME_PT}" ;;

          "MS-DOS")
            NAME="${ARRAY_ROW_COL[0]}"
            NAME="$(trim $NAME)"
            NAME_PT="${NAME}"
            COMMENT="«${NAME}» ${ARRAY_ROW_COL[4],,} for ${ARRAY_ROW_COL[2]}"
            COMMENT_PT="${ARRAY_ROW_COL[5]} «${NAME}» para ${ARRAY_ROW_COL[2]}" ;;

          *)
            NAME="${ARRAY_ROW_COL[0]} - ${ARRAY_ROW_COL[2]}${ARRAY_ROW_COL[8]} - ${ARRAY_ROW_COL[6]}"
            NAME_PT="${ARRAY_ROW_COL[0]} - ${ARRAY_ROW_COL[2]}${ARRAY_ROW_COL[9]} - ${ARRAY_ROW_COL[7]}"
            COMMENT="«${ARRAY_ROW_COL[0]}» ${ARRAY_ROW_COL[4],,} for ${ARRAY_ROW_COL[2]} on ${ARRAY_ROW_COL[6],,}"
            COMMENT_PT="${ARRAY_ROW_COL[5]} «${ARRAY_ROW_COL[0]}» para ${ARRAY_ROW_COL[2]} em ${ARRAY_ROW_COL[7],,}" ;;
        esac
      fi
      FILE_NAME="$SCRIPT_DIR/Desktop Links/Emulators/"
      case "${ARRAY_ROW_COL[2]}" in
        "ZX16" | "ZX48" | "ZX128" | "ZX+2" | "ZX+2A" | "ZX+2B" | "ZX+3" | "ZX+3A" | "ZX+3B" | "TC2048" | "TC2068" | "TS2068")
          FILE_NAME="${FILE_NAME}Sinclair${TYPE}/${NAME}.desktop"
          CATEGORIES="Game;Emulator;GTK;"
          GENERIC_NAME="FUSE - ZX Spectrum Emulator (GTK+ version)"
          ICON="net.sourceforge.fuse_emulator.Fuse"
          EXEC="fuse" ;;

        "C64")
          FILE_NAME="${FILE_NAME}Commodore${TYPE}/${NAME}.desktop"
          CATEGORIES="Game;Emulator;GTK;"
          GENERIC_NAME="VICE - Commodore 64 Emulator (GTK+ version)"
          ICON="/usr/share/pixmaps/c64icon-48x42.xpm"
          EXEC="/usr/bin/x64sc" ;;

        "C128")
          FILE_NAME="${FILE_NAME}Commodore${TYPE}/${NAME}.desktop"
          CATEGORIES="Game;Emulator;GTK;"
          GENERIC_NAME="VICE - Commodore 128 Emulator (GTK+ version)"
          ICON="/usr/share/pixmaps/c128icon-48x42.xpm"
          EXEC="/usr/bin/x128" ;;

        "VIC20")
          FILE_NAME="${FILE_NAME}Commodore${TYPE}/${NAME}.desktop"
          CATEGORIES="Game;Emulator;GTK;"
          GENERIC_NAME="VICE - Commodore VIC-20 Emulator (GTK+ version)"
          ICON="/usr/share/pixmaps/vic20icon-48x42.xpm"
          EXEC="/usr/bin/xvic" ;;

        "VSID")
          FILE_NAME="${FILE_NAME}Commodore${TYPE}/${NAME}.desktop"
          CATEGORIES="Game;Emulator;GTK;"
          GENERIC_NAME="VSID - Commodore Virtual SID Emulator (GTK+ version)"
          ICON="/usr/share/pixmaps/vsid-48x42.xpm"
          EXEC="/usr/bin/vsid" ;;

        "MS-DOS")
          FILE_NAME="${FILE_NAME}MS-DOS${TYPE}/${NAME}.desktop"
          CATEGORIES="Game;Emulator;"
          GENERIC_NAME="DOSBox - MS-DOS Emulator"
          ICON="dosbox"
          EXEC="dosbox" ;;

        "Link")
          FILE_NAME="${FILE_NAME}${ARRAY_ROW_COL[3]}/${NAME}.desktop"
          CATEGORIES="Game;Emulator;"
          GENERIC_NAME="${NAME}"
          EXEC="$(escapePath ${ARRAY_ROW_COL[1]})"
          Ext="${EXEC##*.}"
          case "${Ext}" in
            "html" | "htm")
              ICON="text-html" ;;

            "pdf")
              ICON="application-pdf" ;;

            "txt")
              ICON="text" ;;

            *)
              ICON="empty" ;;
          esac
          #RegEx="^(https?|ftp)://"
          #if [[ "${EXEC}" =~ "${RegEx}" ]]
          if [[ "${EXEC:0:1}" != "/" ]]
          then 
            EXEC="${EXEC}"
          else
            EXEC="file://${EXEC}"
          fi
          ;;

        *)
          echo "ERROR: Unknown emulated platform: ${ARRAY_ROW_COL[2]}" ;;
      esac
      FILE_NAME=$(escapePath $(trim ${FILE_NAME}))
      # Create the shortcut
      echo "[Desktop Entry]" > "${FILE_NAME}"
      echo "Encoding=UTF-8" >> "${FILE_NAME}"
      echo "Version=1.0" >> "${FILE_NAME}"
      echo "Terminal=false" >> "${FILE_NAME}"
      echo "Categories=${CATEGORIES}" >> "${FILE_NAME}"
      if [[ "${TYPE}" == "Link" ]]
      then
        echo "Type=Link" >> "${FILE_NAME}"
        echo "Icon=${ICON}" >> "${FILE_NAME}"
      else
        echo "Type=Application" >> "${FILE_NAME}"
        echo "Icon=${ICON}" >> "${FILE_NAME}"
      fi
      echo "GenericName=${GENERIC_NAME}" >> "${FILE_NAME}"
      echo -e "Name=${NAME}" >> "${FILE_NAME}"
      echo -e "Name[pt]=${NAME_PT}" >> "${FILE_NAME}"
      echo -e "Comment=${COMMENT}" >> "${FILE_NAME}"
      echo -e "Comment[pt]=${COMMENT_PT}" >> "${FILE_NAME}"
      if [[ "${TYPE}" == "" ]]
      then
        echo -e "Exec=${EXEC} ${ARRAY_ROW_COL[3]}" >> "${FILE_NAME}"
      else
        case "${ARRAY_ROW_COL[2]}" in
          "Link")
            echo -e "URL=${EXEC}" >> "${FILE_NAME}" ;;

          "MS-DOS")
            echo -e "Exec=${EXEC} $(escapePath ${ARRAY_ROW_COL[3]})" >> "${FILE_NAME}" ;;

          *)
            echo -e "Exec=${EXEC} ${ARRAY_ROW_COL[3]} \"$HOME/${ARRAY_ROW_COL[1]}\"" >> "${FILE_NAME}" ;;
        esac
      fi
      # Make the shortcut executable
      chmod 775 "${FILE_NAME}"
    fi
  fi
done < "./../Links.csv"

#read -n1 -r -s -p "Press any key to continue..." ; echo

