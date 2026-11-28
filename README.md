# NX809J userdebug ROM — 1.2.8-beta2 (English)

This repository provides the authorized multi-volume userdebug factory package used as a reference for RedMagic 11 Pro (NX809J) driver reconstruction.

The binary package is published as the GitHub Release **v1.2.8-beta2**. It consists of eight ZIP volumes (`debug.z01`–`debug.z07` and `debug.zip`) totaling 13,230,237,491 bytes. The archive contains 110 files (20,295,212,802 bytes unpacked). The expanded `debug/` directory is not duplicated in the release.

## Download and extract, in order

1. Clone this small repository so you also get the checksum manifest and extraction script:

   ```powershell
   git clone https://github.com/Coding-BR/nx809j-userdebug-rom.git
   cd nx809j-userdebug-rom
   ```

2. Install [GitHub CLI](https://cli.github.com/) and [7-Zip](https://www.7-zip.org/).
3. Download **all** release volumes into one folder. Do not download `debug.zip` by itself:

   ```powershell
   gh release download v1.2.8-beta2 --repo Coding-BR/nx809j-userdebug-rom --dir .\downloads
   ```

4. Verify every volume against `SHA256SUMS.txt` and extract the multipart ZIP:

   ```powershell
   .\scripts\verify-and-extract.ps1 -ArchiveDirectory .\downloads -OutputDirectory .\extracted
   ```

5. The extracted firmware files are in `.extracteddebug\`.

You can also open the [v1.2.8-beta2 release](https://github.com/Coding-BR/nx809j-userdebug-rom/releases/tag/v1.2.8-beta2) and download all eight assets manually into the same folder before step 4.

## Scope and handling

This repository is for static analysis and driver reconstruction. It does not provide flashing instructions. Confirm the device model and build before using any image; flashing can erase data or make a device unbootable.

The firmware binaries include software and other materials from their respective upstream rights holders. Permission to redistribute this package was confirmed by the project maintainer. That permission does not relicense third-party components or grant rights beyond its stated scope. See [DISTRIBUTION.md](DISTRIBUTION.md).
