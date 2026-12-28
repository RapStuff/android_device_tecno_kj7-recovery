#
# SPDX-License-Identifier: Apache-2.0
#

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)

ifneq ($(wildcard $(SRC_TARGET_DIR)/product/developer_gsi_keys.mk),)
$(call inherit-product, $(SRC_TARGET_DIR)/product/developer_gsi_keys.mk)
else ifneq ($(wildcard $(SRC_TARGET_DIR)/product/gsi_keys.mk),)
$(call inherit-product, $(SRC_TARGET_DIR)/product/gsi_keys.mk)
endif

# Enable project quotas and casefolding for emulated storage without sdcardfs
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)

# Enable Virtual A/B OTA
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/launch_with_vendor_ramdisk.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/compression_with_xor.mk)

ENABLE_VIRTUAL_AB := true
AB_OTA_UPDATER := true

AB_OTA_PARTITIONS += \
    boot \
    dtbo \
    init_boot \
    lk \
    odm_dlkm \
    product \
    system \
    system_ext \
    vbmeta \
    vbmeta_system \
    vbmeta_vendor \
    vendor \
    vendor_boot \
    vendor_dlkm

PRODUCT_PACKAGES += \
    hwservicemanager

PRODUCT_PROPERTY_OVERRIDES += ro.twrp.vendor_boot=true

# Dynamic partitions
PRODUCT_CHARACTERISTICS := nosdcard
PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_BUILD_SUPER_PARTITION := false
PRODUCT_BUILD_SUPER_EMPTY_IMAGE := false

# API
PRODUCT_SHIPPING_API_LEVEL := 31
PRODUCT_TARGET_VNDK_VERSION := 31
PRODUCT_OTA_ENFORCE_VINTF_KERNEL_REQUIREMENTS := false

# Fastbootd
PRODUCT_PACKAGES += \
    fastbootd \
    android.hardware.fastboot@1.1-impl-mock

# Boot control
PRODUCT_PACKAGES += \
    android.hardware.boot-service.default_recovery

# Health HAL (AIDL, recovery variant)
PRODUCT_PACKAGES += \
    android.hardware.health-service.example_recovery

# Keymaster / Keystore / Security
PRODUCT_PACKAGES += \
    android.system.keystore2 \
    android.hardware.security.keymint \
    android.hardware.security.secureclock \
    android.hardware.security.sharedsecret

# MTK preloader path utils
PRODUCT_PACKAGES += \
    mtk_plpath_utils.recovery

# Update engine
PRODUCT_PACKAGES += \
    update_engine \
    update_engine_sideload

PRODUCT_PACKAGES_DEBUG += \
    bootctl \
    update_engine_client
