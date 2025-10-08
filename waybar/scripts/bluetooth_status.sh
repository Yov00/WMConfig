#!/bin/bash

# Check if Bluetooth is powered on
if ! bluetoothctl show | grep -q "Powered: yes"; then
  echo " Off"
  exit 0
fi

# Get the name of the connected device (if any)
DEVICE_NAME=$(bluetoothctl info | grep "Name:" | cut -d ' ' -f2-)

if [ -n "$DEVICE_NAME" ]; then
  echo " $DEVICE_NAME"
else
  echo " On"
fi
