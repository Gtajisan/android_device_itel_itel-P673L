#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

# Intentionally empty: modern Android build systems discover products from
# AndroidProducts.mk (COMMON_LUNCH_CHOICES). Avoid deprecated add_lunch_combo.
# Newer Android build systems consume COMMON_LUNCH_CHOICES from AndroidProducts.mk.
# Keep add_lunch_combo only for older branches that do not support it yet.
if [ -n "${ANDROID_BUILD_TOP}" ] && [ -f "${ANDROID_BUILD_TOP}/build/make/core/product.mk" ] \
    && grep -q "COMMON_LUNCH_CHOICES" "${ANDROID_BUILD_TOP}/build/make/core/product.mk"; then
    return
fi

add_lunch_combo twrp_p673l-user
add_lunch_combo twrp_p673l-userdebug
add_lunch_combo twrp_p673l-eng
