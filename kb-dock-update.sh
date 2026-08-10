#!/bin/bash

printf "=============\nITE Debug - Change the permission of updater tool\n=============\n"
chmod 777 ./usb-updater2/usb_updater2
if [ $? -ne 0 ]; then
	printf "Failed to change the permission\n"
	exit
fi

printf "=============\nITE Debug - Update RO region\n=============\n"
# Update RO region
./usb-updater2//usb_updater2 -d 18d1:5067 $1

# Wait 1 sec and then send "STAY_IN_RO" command
sleep 1.0
./usb-updater2/usb_updater2 -d 18d1:5067 -s

printf "=============\nITE Debug - Update RW region\n=============\n"
./usb-updater2/usb_updater2 -d 18d1:5067 $1

printf "=============\nITE Debug - Wait 5 sec and get RO/RW firmware version\n=============\n"
sleep 5;
./usb-updater2/usb_updater2 -d 18d1:5067 -f
