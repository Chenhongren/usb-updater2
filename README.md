# FORK FROM:

- https://chromium.googlesource.com/chromiumos/platform/ec/+/refs/heads/main/extra/usb_updater
- https://chromium.googlesource.com/chromiumos/third_party/flashmap/

# Execution File (Windows x64)

- Open the repository's **Actions** tab
- Select **Build Windows x64**
- Choose the workflow run (branch: **main-windows**)
- Download the `usb_updater2-windows-x64` artifact

*<Note> The artifact contains `usb_updater2.exe` and `libusb-1.0.dll`*

# USAGE
- Open Windows **Device Manager**
- Make sure the Spikyrock device (interface 3 which indicate Gupdate) is installed.
  *<Note> If not, you may see -*
    ```
    C:\Users\abe84\Downloads\usb_updater2-windows-x64>.\usb_updater2.exe -d 18d1:5067 -f
    Found device.
    Found interface 3, IN ep 0x86(64), OUT ep 0xb(64)
    D:/a/usb-updater2/usb-updater2/usb-updater2/usb_updater2.c:508, libusb_claim_interface returned -12 (Operation not supported or unimplemented on this platform)
    ```
    *Please install WinUSB driver by (Zadig)[https://zadig.akeo.ie/] tool*

- Run **usb_updater2.exe** tool
```
PS C:\Users\abe84\Downloads\usb_updater2-windows-x64> .\usb_updater2.exe -d 18d1:5067 -f | Select-String -Pattern "fw version"

current fw version RW:spikyrock-0.3.5-500f74b+
writable fw version RO:spikyrock-0.3.5-500f74b+

PS C:\Users\abe84\Downloads\usb_updater2-windows-x64> .\usb_updater2.exe -d 18d1:5067 .\ec.bin -n
read 524288(0x80000) bytes from .\ec.bin
Found device.
Found interface 3, IN ep 0x86(64), OUT ep 0xb(64)
READY
-------
start
target running protocol version 6 (type 1)
maximum PDU size: 1024
Flash protection status: 02c1
version:         spikyrock-0.3.6-500f74b+
key_version: 1
min_rollback: 0
offset: writable at 0
sending 0x3df40 bytes to 0
-------
update complete
image updated

PS C:\Users\abe84\Downloads\usb_updater2-windows-x64> .\usb_updater2.exe -d 18d1:5067 -o
Found device.
Found interface 3, IN ep 0x86(64), OUT ep 0xb(64)
READY
-------
start
target running protocol version 6 (type 1)
maximum PDU size: 1024
Flash protection status: 02c1
version:         spikyrock-0.3.6-500f74b+
key_version: 1
min_rollback: 0
offset: writable at 0
D:/a/usb-updater2/usb-updater2/usb-updater2/usb_updater2.c:300, libusb_bulk_transfer returned -9 (Pipe error)

PS C:\Users\abe84\Downloads\usb_updater2-windows-x64> .\usb_updater2.exe -d 18d1:5067 -f | Select-String -Pattern "fw version"

current fw version RO:spikyrock-0.3.6-500f74b+
writable fw version RW:spikyrock-0.3.5-500f74b+


PS C:\Users\abe84\Downloads\usb_updater2-windows-x64> .\usb_updater2.exe -d 18d1:5067 .\ec.bin
read 524288(0x80000) bytes from .\ec.bin
Found device.
Found interface 3, IN ep 0x86(64), OUT ep 0x5(64)
READY
-------
start
target running protocol version 6 (type 1)
maximum PDU size: 1024
Flash protection status: 02c1
version:         spikyrock-0.3.5-500f74b+
key_version: 1
min_rollback: 0
offset: writable at 0x40000
sending 0x3fdb8 bytes to 0x40000
-------
update complete
D:/a/usb-updater2/usb-updater2/usb-updater2/usb_updater2.c:300, libusb_bulk_transfer returned -9 (Pipe error)

PS C:\Users\abe84\Downloads\usb_updater2-windows-x64> .\usb_updater2.exe -d 18d1:5067 -f | Select-String -Pattern "fw version"

current fw version RW:spikyrock-0.3.6-500f74b+
writable fw version RO:spikyrock-0.3.6-500f74b+
```

