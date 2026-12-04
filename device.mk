#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# AAPT
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := xxxhdpi

# Audio
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/audio/audio_policy_volumes.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy_volumes.xml \
    $(LOCAL_PATH)/configs/audio/default_volume_tables.xml:$(TARGET_COPY_OUT_VENDOR)/etc/default_volume_tables.xml

# Boot animation
TARGET_SCREEN_HEIGHT := 2772
TARGET_SCREEN_WIDTH := 1240

# Display
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/display/displayconfig.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_id_4630946336619243649.xml

$(call soong_config_set,qtidisplay,pxlw_vendor_namespace,vendor/realme/senna)
$(call soong_config_set_bool,qtidisplay,pxlw_hw_iris5,true)

# Fingerprint
PRODUCT_PACKAGES += \
    android.hardware.biometrics.fingerprint-service.oplus

$(call soong_config_set,surfaceflinger,udfps_lib,//hardware/oplus:libudfps_extension.oplus)
$(call soong_config_set_bool,qtidisplay,oplus_udfps,true)

# IR
PRODUCT_PACKAGES += \
    android.hardware.ir-service.oplus

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.consumerir.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.consumerir.xml

# Lights
PRODUCT_PACKAGES += \
    android.hardware.light-service.senna

# Overlays
DEVICE_PACKAGE_OVERLAYS += \
    $(LOCAL_PATH)/overlay-lineage

PRODUCT_PACKAGES += \
    OPlusFrameworksResTarget \
    OPlusFrameworksResTargetNeo5 \
    OPlusSettingsProviderResTarget \
    OPlusSettingsProviderResTargetNeo5 \
    OPlusSettingsProviderResTargetNeo5240W \
    OPlusSettingsResTarget \
    OPlusSystemUIResTarget

# Power
$(call soong_config_set,qtipower,tap_to_wake_node,/proc/touchpanel/double_tap_enable)

# Charger firmware configuration
PRODUCT_PACKAGES += \
    init.senna.charger.rc \
    init.senna.charger.rc.recovery

CHARGER_CONFIG_FILES := $(wildcard \
    $(LOCAL_PATH)/configs/charger/*/odm/firmware/fastchg/*.txt \
    $(LOCAL_PATH)/configs/charger/*/odm/firmware/fastchg/*.csv \
    $(LOCAL_PATH)/configs/charger/*/odm/firmware/fastchg/*/*.txt)

PRODUCT_COPY_FILES += $(foreach f,$(CHARGER_CONFIG_FILES), \
    $(f):$(TARGET_COPY_OUT_ODM)/$(patsubst $(LOCAL_PATH)/configs/charger/%,%,$(f)) \
    $(f):$(TARGET_COPY_OUT_RECOVERY)/root/vendor/odm/$(patsubst $(LOCAL_PATH)/configs/charger/%,%,$(f)))

# Regional properties
REGIONAL_PROP_FILES := $(wildcard $(LOCAL_PATH)/properties/*/*.prop)

PRODUCT_COPY_FILES += $(foreach f,$(REGIONAL_PROP_FILES), \
    $(f):$(TARGET_COPY_OUT_ODM)/etc/$(patsubst $(LOCAL_PATH)/properties/%,%,$(f)) \
    $(f):$(TARGET_COPY_OUT_RECOVERY)/root/vendor/odm/etc/$(patsubst $(LOCAL_PATH)/properties/%,%,$(f)))

# Sensors
PRODUCT_PACKAGES += \
    sensors.udfps

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Vibrator
PRODUCT_PACKAGES += \
    android.hardware.vibrator.service.oplus-richtap

$(call soong_config_set_bool,OPLUS_LINEAGE_VIBRATOR_HAL,LEGACY_RICHTAP,true)

# Inherit from the common OEM chipset makefile.
$(call inherit-product, device/oneplus/sm8450-common/common.mk)

# Inherit from the proprietary files makefile.
$(call inherit-product, vendor/realme/senna/senna-vendor.mk)
