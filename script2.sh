#!/bin/bash
# Script 2: FOSS Package Inspector

PACKAGE="git"

if dpkg -l | grep -q $PACKAGE; then
    echo "$PACKAGE is installed."
    dpkg -s $PACKAGE | grep -E 'Version|Maintainer'
else
    echo "$PACKAGE is NOT installed."
fi

case $PACKAGE in
 git) echo "Git: version control system for open collaboration" ;;
 firefox) echo "Firefox: open web browser" ;;
 vlc) echo "VLC: open media player" ;;
 apache2) echo "Apache: web server" ;;
 *) echo "Unknown package" ;;
esac
