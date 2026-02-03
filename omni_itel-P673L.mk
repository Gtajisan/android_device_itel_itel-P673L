#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common Omni stuff.
$(call inherit-product, vendor/omni/config/common.mk)

# Inherit from itel-P673L device
$(call inherit-product, device/itel/itel-P673L/device.mk)

PRODUCT_DEVICE := itel-P673L
PRODUCT_NAME := omni_itel-P673L
PRODUCT_BRAND := Itel
PRODUCT_MODEL := itel P673L
PRODUCT_MANUFACTURER := itel

PRODUCT_GMS_CLIENTID_BASE := android-itel

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="vnd_p673l_xe67f-user 12 SP1A.210812.016 970962 release-keys"

BUILD_FINGERPRINT := Itel/P673L-OP/itel-P673L:12/SP1A.210812.016/251124V1470:user/release-keys
