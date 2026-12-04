#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from senna device
$(call inherit-product, device/realme/senna/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_NAME := lineage_senna
PRODUCT_DEVICE := senna
PRODUCT_MANUFACTURER := realme
PRODUCT_BRAND := realme
PRODUCT_MODEL := RMX3709

PRODUCT_GMS_CLIENTID_BASE := android-realme

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="qssi-user 16 BP2A.250605.015 1793773626790 release-keys" \
    BuildFingerprint=realme/RMX3709TR/REE2B2L1:16/BP2A.250605.015/T.2d783c8-6a6572-6b093d:user/release-keys \
    DeviceName=REE2B2L1 \
    DeviceProduct=RMX3709TR \
    SystemDevice=REE2B2L1 \
    SystemName=RMX3709TR
