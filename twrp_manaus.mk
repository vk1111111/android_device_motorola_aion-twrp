#
# Copyright (C) 2024 The Android Open Source Project
# Copyright (C) 2024 TeamWin Recovery Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
DEVICE_PATH := device/motorola/aion
DEVICE_CODENAME := aion


# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)

# Installs gsi keys into ramdisk, to boot a developer GSI with verified boot.
$(call inherit-product, $(SRC_TARGET_DIR)/product/gsi_keys.mk)

# Inherit from our custom product configuration.
$(call inherit-product, vendor/twrp/config/common.mk)

# Device specific configs.
$(call inherit-product, device/motorola/aion/device.mk)


# Device identifier - It MUST match the file name
PRODUCT_DEVICE := aion
PRODUCT_NAME := twrp_aion
PRODUCT_BRAND := motorola
PRODUCT_MODEL := motorola edge 2023
PRODUCT_MANUFACTURER := motorola

# OTA assert
TARGET_OTA_ASSERT_DEVICE := aion,aion_g,edge2023
