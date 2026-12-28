#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from kj7 device configuration
$(call inherit-product, device/tecno/kj7/device.mk)

# Inherit common OrangeFox/TWRP configuration
$(call inherit-product, vendor/twrp/config/common.mk)

PRODUCT_NAME := twrp_kj7
PRODUCT_DEVICE := kj7
PRODUCT_BRAND := TECNO
PRODUCT_MODEL := TECNO KJ7
PRODUCT_MANUFACTURER := TECNO
PRODUCT_GMS_CLIENTID_BASE := android-transsion
