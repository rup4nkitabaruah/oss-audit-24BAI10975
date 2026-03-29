#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Your Name | Roll: 22BCE1234
# Purpose: Checks if Git is installed and shows its details

PACKAGE="git"

echo "=============================================="
echo "          FOSS PACKAGE INSPECTOR             "
echo "=============================================="

# if-else: check whether the package exists on this system
if command -v $PACKAGE &>/dev/null; then
    echo "✔  $PACKAGE is INSTALLED"
    echo ""

    # Get the version number
    VERSION=$(git --version | awk '{print $3}')
    echo "Version      : $VERSION"

    # Get install location
    LOCATION=$(which git)
    echo "Installed at : $LOCATION"

else
    echo "✘  $PACKAGE is NOT installed"
    echo "Install with : sudo apt install git (Linux)"
    echo "           or: brew install git (Mac)"
fi

echo ""
echo "--- Philosophy Note ---"

# case statement: print a note based on which package
case $PACKAGE in
    git)
        echo "Git: Born in 2005 when Linus Torvalds rejected"
        echo "proprietary version control. Built in 10 days."
        echo "Now used by 100+ million developers worldwide."
        ;;
    httpd|apache2)
        echo "Apache: The web server that built the open internet."
        ;;
    mysql)
        echo "MySQL: Open source at the heart of millions of apps."
        ;;
    firefox)
        echo "Firefox: A nonprofit fighting for an open web."
        ;;
    vlc)
        echo "VLC: Built by students. Plays anything. Costs nothing."
        ;;
    *)
        echo "$PACKAGE: Another brick in the open source foundation."
        ;;
esac

echo "=============================================="

