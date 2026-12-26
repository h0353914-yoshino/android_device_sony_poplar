#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Include from common device tree
$(call inherit-product, device/sony/yoshino-common/yoshino.mk)

# AAPT
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREBUILT_DPI := xxhdpi xhdpi hdpi
PRODUCT_AAPT_PREF_CONFIG := xxhdpi

# Audio
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/audio/audio_platform_info.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_platform_info.xml \
    $(LOCAL_PATH)/configs/audio/mixer_paths_tasha.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths_tasha.xml

# NFC
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/nfc/libnfc-nxp.conf:$(TARGET_COPY_OUT_VENDOR)/etc/libnfc-nxp.conf

# Boot animation
TARGET_SCREEN_HEIGHT := 1920
TARGET_SCREEN_WIDTH := 1080

# Overlays
DEVICE_PACKAGE_OVERLAYS += \
    $(LOCAL_PATH)/overlay

# Ramdisk
PRODUCT_PACKAGES += \
    fstab.qcom \
    fstab.qcom.ramdisk

# FeliCa 營運商設定
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/felica/docomo/common.cfg:$(TARGET_COPY_OUT_VENDOR)/etc/felica/docomo/common.cfg \
    $(LOCAL_PATH)/configs/felica/docomo/mfm.cfg:$(TARGET_COPY_OUT_VENDOR)/etc/felica/docomo/mfm.cfg \
    $(LOCAL_PATH)/configs/felica/docomo/mfs.cfg:$(TARGET_COPY_OUT_VENDOR)/etc/felica/docomo/mfs.cfg

FELICA_CFG_VARIANTS := softbank kddi
PRODUCT_COPY_FILES += $(foreach v,$(FELICA_CFG_VARIANTS),$(foreach f,common.cfg mfm.cfg mfs.cfg,\
    $(LOCAL_PATH)/configs/felica/$(v)/$(f):$(TARGET_COPY_OUT_VENDOR)/etc/felica/$(v)/$(f)))

# Soong
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Inherit vendor makefiles
$(call inherit-product, vendor/sony/poplar/poplar-vendor.mk)

# Fingerprint
PRODUCT_VENDOR_PROPERTIES += \
    ro.vendor.fingerprint.sensor_y=728
