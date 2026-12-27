# bootmediamaker

This program creates bootable USB memory sticks, SD cards and other removable devices from ISO images and raw disk images (such as the `.img` files some distributions publish). It supports most Linux distributions and Windows 10 and 11 ISO images. It can run on Linux and Windows.

![The graphical program: a USB memory stick, a disk image, the options, and START](docs/user/images/bootmediamaker-gui.png)

## Highlights

- **Flexible:** With most ISO images, the files from the image are written to a FAT32 filesystem spanning the device, with an optional exFAT data partition for large files. This allows the rest of the space to be available for storing additional files. When an ISO cannot be copied that way, bootmediamaker copies it byte for byte in block mode; a raw disk image is always copied that way.
- **BIOS and UEFI:** Both UEFI (with Secure Boot when the ISO supports it) and legacy BIOS boot modes are supported.
- **Linux:** Debian, Ubuntu, Fedora, Linux Mint, Arch Linux, Rocky Linux, AlmaLinux and many more are tested by booting the devices bootmediamaker writes. bootmediamaker knows how each family of ISOs boots rather than each version, so new releases work without an update; other Linux ISOs are handled by generic rules.
- **Windows:** Windows 10 and 11 ISO images can be written to the FAT32 file system on the device, with Secure Boot and no third-party boot code: the large `install.wim` is split into parts that Windows Setup reads as one image.
- **Safe:** Only USB and removable devices are offered, the disks of the running system are refused, and the plan is shown before anything is written.
- **Self-contained:** No external commands are needed. The text program, `bootmediamaker-tui`, is a fully static binary.
- **Runs as non-root:** It can run as a non-root user on a desktop, asking for permission to write the device through udisks2 and polkit.
- **Two interfaces:** The graphical version of the program for Linux works with both X11 and Wayland. A text user interface is also provided to be used in a terminal.
- **Reproducible:** Anyone can rebuild a release from its source and get the exact same binary to confirm the official binary is built from the source code which is distributed.
- **Free software:** This program is free software distributed under the GPL-3.0-or-later.

## Development

The source code of this program has been written using artificial intelligence, and it comes with many automated tests to make sure the program works as expected.

How it works and why: [the design document](docs/design/overview.md). Building, testing and adding a distribution: [docs/developer/](docs/developer/).

## License

bootmediamaker is free software: you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation, either version 3 of the License, or (at your option) any later version. It is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See `LICENSE` (SPDX: `GPL-3.0-or-later`).

bootmediamaker includes code ported from syslinux (GPL-2.0-or-later) and embeds other projects' work: `THIRDPARTY.md` credits each of them, and every release archive carries their license texts in `licenses/`.
