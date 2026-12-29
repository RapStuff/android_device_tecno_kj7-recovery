#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/tecno/kj7

# Inherit from device configuration
$(call inherit-product, $(DEVICE_PATH)/device.mk)

# Inherit common TWRP / OrangeFox configuration
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit device-specific OrangeFox settings
$(call inherit-product-if-exists, $(DEVICE_PATH)/fox_kj7.mk)

# Device identifier
PRODUCT_RELEASE_NAME := kj7
PRODUCT_NAME := twrp_kj7
PRODUCT_DEVICE := kj7
PRODUCT_BRAND := TECNO
PRODUCT_MODEL := TECNO KJ7
PRODUCT_MANUFACTURER := TECNO
PRODUCT_GMS_CLIENTID_BASE := android-transsion
