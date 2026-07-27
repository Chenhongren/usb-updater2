# FORK FROM:

- https://chromium.googlesource.com/chromiumos/platform/ec/+/refs/heads/main/extra/usb_updater
- https://chromium.googlesource.com/chromiumos/third_party/flashmap/

# BUILD
- compile and install libfmap shared library

  ```sh
  $ cd flashmap
  $ make all
  $ sudo make install
  $ find /usr/lib* -name "libfmap*"
  ```

- build usb_updater2 tool
  ```sh
  $ cd usb-updater2/
  $ make
  ```

# USAGE
```
ren@ren-hp:~/usb-updater2$ sudo bash kb-dock-update.sh ../ec.bin
=============
ITE Debug - Change the permission of updater tool
=============
=============
ITE Debug - Update RO region
=============
read 524288(0x80000) bytes from ../ec.bin
Found device.
Found interface 3, IN ep 0x86(64), OUT ep 0xb(64)
READY
-------
start
target running protocol version 6 (type 1)
maximum PDU size: 1024
Flash protection status: 02c1
version:          spikyrock-0.0.0-6e99cff
key_version: 1
min_rollback: 0
offset: writable at 0
sending 0x3df40 bytes to 0
-------
update complete
usb_updater2.c:289, libusb_bulk_transfer returned -1 (Input/Output Error)
Found device.
Found interface 3, IN ep 0x86(64), OUT ep 0x5(64)
READY
-------
start
target running protocol version 6 (type 1)
maximum PDU size: 1024
Flash protection status: 02c1
version:          spikyrock-0.0.0-6e99cff
key_version: 1
min_rollback: 0
offset: writable at 0x40000
sent command 2, resp 0
=============
ITE Debug - Update RW region
=============
read 524288(0x80000) bytes from ../ec.bin
Found device.
Found interface 3, IN ep 0x86(64), OUT ep 0x5(64)
READY
-------
start
target running protocol version 6 (type 1)
maximum PDU size: 1024
Flash protection status: 02c1
version:          spikyrock-0.0.0-6e99cff
key_version: 1
min_rollback: 0
offset: writable at 0x40000
sending 0x3fdb8 bytes to 0x40000
-------
update complete
usb_updater2.c:289, libusb_bulk_transfer returned -1 (Input/Output Error)
=============
ITE Debug - Wait 5 sec and get RO/RW firmware version
=============
Found device.
Found interface 3, IN ep 0x86(64), OUT ep 0xb(64)
READY
-------
start
target running protocol version 6 (type 1)
maximum PDU size: 1024
Flash protection status: 02c1
version:          spikyrock-0.0.0-6e99cff
key_version: 1
min_rollback: 0
offset: writable at 0
Current versions:
Writable          spikyrock-0.0.0-6e99cff
```

