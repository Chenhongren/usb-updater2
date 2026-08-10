# FORK FROM:

- https://chromium.googlesource.com/chromiumos/platform/ec/+/refs/heads/main/extra/usb_updater
- https://chromium.googlesource.com/chromiumos/third_party/flashmap/

# BUILD

## Windows x64

The Windows port builds a native command-line executable with MSYS2 UCRT64
and libusb. Install [MSYS2](https://www.msys2.org/) in `C:\msys64`, then run
PowerShell from the repository root:

### Build on GitHub without installing MSYS2

1. Push this repository to GitHub.
2. Open the repository's **Actions** tab.
3. Select **Build Windows x64**.
4. Choose **Run workflow**.
5. After the job succeeds, download the `usb_updater2-windows-x64`
   artifact from the workflow run.

The artifact contains `usb_updater2.exe` and `libusb-1.0.dll`. End users do
not need MSYS2, GCC, CMake, or Ninja.

### Build locally with MSYS2

```powershell
.\build-windows.ps1
```

The distributable files are written to `dist\windows-x64`. The target USB
interface must use a libusb-compatible Windows driver (WinUSB is recommended).
Use Zadig only on the firmware-update interface, not on unrelated interfaces
of a composite device.

Example:

```powershell
.\dist\windows-x64\usb_updater2.exe -f
.\dist\windows-x64\usb_updater2.exe firmware.bin
```

### Linux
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

