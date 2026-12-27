#!/bin/bash

# Always work from this script's directory, wherever it is run from.
cd "$(dirname "$0")" || exit 1

# Rebuild first, so we never flash firmware older than the source.
# (CMake 4+ needs this to accept the Pico SDK's older pioasm project.)
export CMAKE_POLICY_VERSION_MINIMUM=3.5
if ! cmake -S . -B build -DCMAKE_BUILD_TYPE=Release || ! cmake --build build -j8; then
    echo -e "\n\n************ BUILD FAILED - nothing uploaded *****************\n\n"
    exit 1
fi
echo -e "\nFirmware to upload:"
ls -l build/tonegen-v4.elf

while true
do
    echo "Press enter..."
    read foo || exit 0
    if ~/RP2040/_upload_swd.sh ./build/tonegen-v4.elf; then
        echo -e "\n\n------- upload okay --------\n\n"
    else
        echo -e "\n\n************ UPLOAD FAILED *****************\n\n"
    fi
    echo -e "\a"
    sleep 1
    echo -e "\a"
    sleep 1
    echo -e "\a"
    sleep 1
    echo -e "\a"
done
