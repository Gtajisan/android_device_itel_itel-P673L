#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from these products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit common recovery config (TWRP/OrangeFox base).
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit from this device tree.
$(call inherit-product, device/itel/p673l/device.mk)

PRODUCT_DEVICE := p673l
PRODUCT_NAME := twrp_p673l
PRODUCT_BRAND := itel
PRODUCT_MODEL := itel P673L
PRODUCT_MANUFACTURER := itel

PRODUCT_GMS_CLIENTID_BASE := android-itel

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="vnd_p673l_xe67f-user 12 SP1A.210812.016 970962 release-keys"

BUILD_FINGERPRINT := Itel/P673L-OP/p673l:12/SP1A.210812.016/251124V1470:user/release-keys
