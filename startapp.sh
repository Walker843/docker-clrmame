#!/bin/sh
# startapp.sh - Launches clrmame UI under Wine

export WINEPREFIX=/config/wine
export WINEDEBUG=-all

# Initialize Wine prefix on first run
if [ ! -d "$WINEPREFIX" ]; then
    echo "Initializing Wine prefix..."
    wineboot --init
fi

exec wine /opt/clrmame/clrmameUI.exe
