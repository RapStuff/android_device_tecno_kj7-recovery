#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/tecno/kj7

TARGET_RECOVERY_DEVICE_DIRS := \
    $(DEVICE_PATH)

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-2a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := cortex-a76
TARGET_CPU_VARIANT_RUNTIME := cortex-a76

# Bootloader / Platform
TARGET_BOARD_PLATFORM := mt6789
TARGET_BOOTLOADER_BOARD_NAME := TECNO-KJ7
TARGET_NO_BOOTLOADER := true

# Build rules
BUILD_BROKEN_DUP_RULES := true
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true
BUILD_BROKEN_MISSING_REQUIRED_MODULES := true
BUILD_BROKEN_USES_NETWORK := true
ALLOW_MISSING_DEPENDENCIES := true

# Kernel / vendor_boot v4 (pure GKI kernel lives in boot, generic ramdisk in init_boot)
TARGET_NO_KERNEL := true
BOARD_USES_GENERIC_KERNEL_IMAGE := true
# Use GZIP (default in core/Makefile; CONFIG_RD_GZIP=y in KJ7 6.12 GKI kernel)
# so the full OrangeFox fox_16.0 + 6.12 module ramdisk fits in 64 MiB vendor_boot.
BOARD_KERNEL_SEPARATED_DTBO := true
TARGET_PREBUILT_DTB := $(DEVICE_PATH)/prebuilt/dtb.img

BOARD_BOOT_HEADER_VERSION := 4
BOARD_KERNEL_PAGESIZE := 4096
BOARD_KERNEL_BASE := 0x00000000
BOARD_KERNEL_CMDLINE := bootopt=64S3,32N2,64N2

BOARD_MKBOOTIMG_ARGS := \
    --header_version $(BOARD_BOOT_HEADER_VERSION) \
    --board "" \
    --kernel_offset 0x40000000 \
    --ramdisk_offset 0x66f00000 \
    --tags_offset 0x47c80000 \
    --dtb_offset 0x47c80000 \
    --dtb $(TARGET_PREBUILT_DTB)

# AVB
BOARD_AVB_ENABLE := true

# Partitions
BOARD_FLASH_BLOCK_SIZE := 262144
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_INIT_BOOT_IMAGE_PARTITION_SIZE := 8388608
BOARD_VENDOR_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_DTBOIMG_PARTITION_SIZE := 8388608
BOARD_METADATAIMAGE_PARTITION_SIZE := 33554432

BOARD_SUPER_PARTITION_SIZE := 8870707200
BOARD_SUPER_PARTITION_GROUPS := main
BOARD_MAIN_SIZE := 8866512896
BOARD_MAIN_PARTITION_LIST := system system_ext product vendor vendor_dlkm odm_dlkm

BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_SYSTEM_EXTIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_VENDOR_DLKMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_ODM_DLKMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := f2fs
BOARD_USES_METADATA_PARTITION := true

TARGET_COPY_OUT_VENDOR := vendor
TARGET_COPY_OUT_PRODUCT := product
TARGET_COPY_OUT_SYSTEM_EXT := system_ext
TARGET_COPY_OUT_VENDOR_DLKM := vendor_dlkm
TARGET_COPY_OUT_ODM_DLKM := odm_dlkm

# Recovery
BOARD_HAS_LARGE_FILESYSTEM := true
BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT := true
BOARD_INCLUDE_RECOVERY_RAMDISK_IN_VENDOR_BOOT := false
TARGET_NO_RECOVERY := true
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/recovery.fstab
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
TARGET_USES_MKE2FS := true
TARGET_OTA_ASSERT_DEVICE := TECNO-KJ7,TECNO_KJ7,KJ7,kj7

# Properties
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Init
TARGET_INIT_VENDOR_LIB := libinit_kj7

# Crypto (Trustonic TEE + AIDL KeyMint V1 + HIDL Gatekeeper 1.0)
TW_INCLUDE_CRYPTO := true
TW_INCLUDE_CRYPTO_FBE := true
TW_USE_DMCTL := true
OF_USE_DMCTL := 1
TW_USE_FSCRYPT_POLICY := 2
TW_FORCE_KEYMASTER_VER := true

PLATFORM_SECURITY_PATCH := 2099-12-31
PLATFORM_VERSION := 99.87.36
PLATFORM_VERSION_LAST_STABLE := $(PLATFORM_VERSION)
VENDOR_SECURITY_PATCH := $(PLATFORM_SECURITY_PATCH)
BOOT_SECURITY_PATCH := $(PLATFORM_SECURITY_PATCH)

TARGET_RECOVERY_DEVICE_MODULES += \
    libinit_kj7 \
    debuggerd \
    strace \
    libgatekeeper \
    android.hidl.allocator@1.0 \
    android.hidl.memory@1.0 \
    libhidlmemory \
    android.hardware.security.keymint-V1-ndk \
    android.hardware.security.rkp-V1-ndk \
    android.hardware.security.secureclock-V1-ndk \
    android.hardware.security.sharedsecret-V1-ndk

RECOVERY_BINARY_SOURCE_FILES += \
    $(TARGET_OUT_EXECUTABLES)/debuggerd \
    $(TARGET_OUT_EXECUTABLES)/strace

RECOVERY_LIBRARY_SOURCE_FILES += \
    $(TARGET_OUT_SHARED_LIBRARIES)/libgatekeeper.so \
    $(TARGET_OUT_SHARED_LIBRARIES)/android.hidl.allocator@1.0.so \
    $(TARGET_OUT_SHARED_LIBRARIES)/android.hidl.memory@1.0.so \
    $(TARGET_OUT_SHARED_LIBRARIES)/libhidlmemory.so \
    $(TARGET_OUT_SHARED_LIBRARIES)/android.hardware.security.keymint-V1-ndk.so \
    $(TARGET_OUT_SHARED_LIBRARIES)/android.hardware.security.rkp-V1-ndk.so \
    $(TARGET_OUT_SHARED_LIBRARIES)/android.hardware.security.secureclock-V1-ndk.so \
    $(TARGET_OUT_SHARED_LIBRARIES)/android.hardware.security.sharedsecret-V1-ndk.so

# Ensure Gatekeeper symlinks, clean VINTF framework manifest, and recovery SELinux label for boot HAL
BOARD_RECOVERY_IMAGE_PREPARE += \
    mkdir -p $(TARGET_RECOVERY_ROOT_OUT)/vendor/lib64/hw; \
    ln -sf libMcGatekeeper.so $(TARGET_RECOVERY_ROOT_OUT)/vendor/lib64/hw/gatekeeper.trustonic.so; \
    ln -sf libSoftGatekeeper.so $(TARGET_RECOVERY_ROOT_OUT)/vendor/lib64/hw/gatekeeper.default.so; \
    rm -f $(TARGET_RECOVERY_ROOT_OUT)/system/etc/vintf/manifest/android.hardware.health-service.example.xml \
          $(TARGET_RECOVERY_ROOT_OUT)/system/etc/vintf/manifest/android.hardware.boot-service.default.xml; \
    if [ -f $(TARGET_RECOVERY_ROOT_OUT)/system/etc/init/android.hardware.boot-service.default_recovery.rc ]; then \
        sed -i 's/seclabel u:r:hal_bootctl_default:s0/seclabel u:r:recovery:s0/g' \
            $(TARGET_RECOVERY_ROOT_OUT)/system/etc/init/android.hardware.boot-service.default_recovery.rc; \
    fi;

# Display & Battery
TARGET_SCREEN_WIDTH := 1080
TARGET_SCREEN_HEIGHT := 2436
TARGET_SCREEN_DENSITY := 480
TW_THEME := portrait_hdpi
TW_FRAMERATE := 120
TW_BRIGHTNESS_PATH := "/sys/class/leds/lcd-backlight/brightness"
TW_MAX_BRIGHTNESS := 511
TW_DEFAULT_BRIGHTNESS := 256
TW_USE_LEGACY_BATTERY_SERVICES := true

# Tools
TW_INCLUDE_FASTBOOTD := true
TW_INCLUDE_NTFS_3G := true
TW_INCLUDE_FB2PNG := true
TW_INCLUDE_RESETPROP := true
TW_INCLUDE_LPTOOLS := true
TW_EXCLUDE_APEX := true
TW_ENABLE_FS_COMPRESSION := false
TW_NO_FLASH_CURRENT_TWRP := true

# Debug
TARGET_USES_LOGD := true
TWRP_INCLUDE_LOGCAT := true

# OrangeFox fox_16.0 (R12.0) settings
OF_SCREEN_H := 2436
OF_STATUS_H := 108
OF_STATUS_INDENT_LEFT := 48
OF_STATUS_INDENT_RIGHT := 48
OF_CLOCK_POS := 1
OF_ALLOW_DISABLE_NAVBAR := 0
OF_QUICK_BACKUP_LIST := /boot;/init_boot;/vendor_boot;/dtbo;/data;
OF_ENABLE_LPTOOLS := 1
OF_NO_TREBLE_COMPATIBILITY_CHECK := 1
OF_ENABLE_ALL_PARTITION_TOOLS := 1
OF_FORCE_CASEFOLDING := 1
OF_DEFAULT_KEYMASTER_VERSION := 4.1
OF_WIPE_METADATA_AFTER_DATAFORMAT := 1
OF_LOOP_DEVICE_ERRORS_TO_LOG := 1
OF_USE_AIDL_BOOT_CONTROL := 1
OF_VAB_ORS_WIPE_DATA_IS_FORMAT := 1
OF_FORCE_DATA_FORMAT_F2FS := 1
OF_SUPPORT_VBMETA_AVB2_PATCHING := 1
OF_USE_GREEN_LED := 0
OF_FLASHLIGHT_ENABLE := 0
OF_MAINTAINER := ErOneSoul
