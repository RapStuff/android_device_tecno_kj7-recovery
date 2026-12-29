# OrangeFox Recovery device tree for TECNO Spark 20 Pro+ (KJ7)

Device tree for building OrangeFox Recovery `fox_16.0` (R12.0, Android 16 / `bp2a`) for TECNO Spark 20 Pro+ (`TECNO-KJ7`) running kernel 6.12.

## Device specs

| Item | Value |
| --- | --- |
| Device | TECNO Spark 20 Pro+ |
| Codename | `kj7` (`TECNO-KJ7`) |
| SoC | MediaTek Helio G99 (MT6789) |
| Display | 1080x2436 AMOLED, 120 Hz (`rm69220` / `nt37703a`) |
| Touch | `focaltech_ft3683g` / `gt9916_common` |
| Kernel | Prebuilt GKI `6.12.121-android16-7-4k` (lives in `boot`, ramdisk in `init_boot`) |
| Recovery partition | `vendor_boot` v4 (GZIP ramdisk, 64 MiB) |
| Partition layout | Virtual A/B with dynamic partitions (`super`) |
| Encryption stack | Trustonic MobiCore TEE, AIDL KeyMint V1, HIDL Gatekeeper 1.0 |

## What is included

- Prebuilt `mt6789-kj7.dtb` at `prebuilt/dtb.img`
- 206 kernel 6.12 `vendor_ramdisk` modules and metadata in `recovery/root/lib/modules/`
- FocalTech and Goodix touch firmware in `recovery/root/vendor/firmware/`
- Trustonic TEE (`mcDriverDaemon`, `vendor.trustonic.tee@1.1-service`), KeyMint V1, Gatekeeper 1.0, and core `mcRegistry` drivers for FBE decryption (the two large non-crypto TAs `0506...tabin` and `511ead0a...tabin` are omitted to save `vendor_boot` space)
- `mtk_plpath_utils` for UFS/eMMC preloader dm-linear mapping
- `libinit_kj7` for device identity properties
- ConfigFS USB gadget rules for ADB, sideload, fastbootd, MTP, and mass storage
- Recovery fstab (`recovery/root/system/etc/recovery.fstab`) and `recovery/root/system/etc/twrp.flags` covering `boot`, `init_boot`, `vendor_boot`, `dtbo`, `lk`, `vbmeta`, metadata, persist, TranFS (backup-only), and USB-OTG
- Standard OrangeFox configuration split between `fox_kj7.mk` (`OF_*` build vars) and `vendorsetup.sh` (`FOX_*` shell exports)
- Split `system.prop` and `vendor.prop` plus `recovery/root/vendor/etc/ueventd.rc` matching standard TWRP/OrangeFox layout
- `TW_NO_SCREEN_BLANK := true` with `FOX_NO_BLANK_DT2W=1` for reliable MediaTek DRM wake/DT2W, `0..255` normal AMOLED backlight scale (`TW_DEFAULT_BRIGHTNESS := 128`) with `kj7_backlight_sync.sh` after DRM CRTC bind, and default `/sdcard/Fox` storage for persistent settings and themes

Because OrangeFox `fox_16.0` is natively based on Android 16 (`bp2a`), it supports the required `libcxx`/`libbinder_ndk` APIs and HIDL Gatekeeper 1.0 with AIDL KeyMint V1 without the Android 14 backport patches used by older trees. The vendor ramdisk uses GZIP (`CONFIG_RD_GZIP=y` in the KJ7 6.12 GKI kernel) so the full recovery and 6.12 modules fit within the 64 MiB `vendor_boot` partition.

## Building locally

Sync OrangeFox `fox_16.0` in a clean directory:

```sh
git clone https://gitlab.com/OrangeFox/sync.git ~/OrangeFox_sync/sync
cd ~/OrangeFox_sync/sync
./orangefox_sync.sh --branch 16.0 --path ~/fox_16.0
```

Place this repository (`RapStuff/android_device_tecno_kj7-recovery`) at `~/fox_16.0/device/tecno/kj7`, then build:

```sh
cd ~/fox_16.0
export FOX_BUILD_DEVICE=kj7
source build/envsetup.sh
source device/tecno/kj7/vendorsetup.sh
lunch twrp_kj7-bp2a-eng
mka adbd vendorbootimage
```

## Flashing

Back up your existing `vendor_boot` partition before flashing:

```sh
fastboot flash vendor_boot vendor_boot.img
```

## Notes

- The kernel modules in `recovery/root/lib/modules/` target `vermagic: 6.12.121-android16-7-4k SMP preempt mod_unload modversions aarch64`. Update them if your ROM ships a different kernel release.

## Credits

- [OrangeFox Recovery Project](https://orangefox.tech/)
- [Team Win Recovery Project](https://twrp.me/)
- [usermahiro/twrp-device_infinix_Infinix-X6886](https://github.com/usermahiro/twrp-device_infinix_Infinix-X6886) for MT6789 6.12 recovery reference
- [RapStuff/android_device_tecno_kj7](https://github.com/RapStuff/android_device_tecno_kj7) and [RapStuff/android_device_tecno_kj7-kernel](https://github.com/RapStuff/android_device_tecno_kj7-kernel)
