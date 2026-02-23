#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

PRODUCT_MAKEFILES := \
    $(LOCAL_DIR)/twrp_p673l.mk

COMMON_LUNCH_CHOICES := \
    twrp_p673l-user \
    twrp_p673l-userdebug \
    twrp_p673l-eng

# Expose OrangeFox variants only when OrangeFox common config exists in the manifest.
ifneq ($(wildcard vendor/fox/config/common.mk),)
PRODUCT_MAKEFILES += \
    $(LOCAL_DIR)/fox_p673l.mk

COMMON_LUNCH_CHOICES += \
    fox_p673l-user \
    fox_p673l-userdebug \
    fox_p673l-eng
endif
