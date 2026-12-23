# Common YugenProject stuff.

# Bootanimation
ifeq ($(strip $(TARGET_SCREEN_WIDTH)),)
    $(warning "TARGET_SCREEN_WIDTH is undefined, assuming 1080p")
else
    $(call soong_config_set,vendor_custom,bootanimation_res,$(TARGET_SCREEN_WIDTH))
endif

PRODUCT_PACKAGES += \
    bootanimation_yugenproject

# Call Recording
TARGET_CALL_RECORDING_SUPPORTED ?= true

ifneq ($(TARGET_CALL_RECORDING_SUPPORTED),false)
PRODUCT_COPY_FILES += \
    vendor/custom/config/permissions/com.google.android.apps.dialer.call_recording_audio.features.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/com.google.android.apps.dialer.call_recording_audio.features.xml
endif

# Charger
WITH_LINEAGE_CHARGER := false
PRODUCT_PACKAGES += \
    custom_charger_animation \
    custom_charger_animation_vendor

# Enable Material Design 3 Expressive
PRODUCT_PRODUCT_PROPERTIES += is_expressive_design_enabled=true

# Face Unlock
TARGET_FACE_UNLOCK_SUPPORTED ?= $(TARGET_SUPPORTS_64_BIT_APPS)
TARGET_PROVIDES_FACE_UNLOCK_HAL ?= false

ifeq ($(TARGET_PROVIDES_FACE_UNLOCK_HAL), false)
ifeq ($(TARGET_FACE_UNLOCK_SUPPORTED),true)
PRODUCT_PACKAGES += \
    ParanoidSense

PRODUCT_SYSTEM_EXT_PROPERTIES += \
    ro.face.sense_service=true

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.biometrics.face.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/android.hardware.biometrics.face.xml
endif
endif

# Fonts
# Geist Sans (OFL-1.1) replaces the "sans-serif" family.
# See vendor/custom/fonts/README.md.
PRODUCT_COPY_FILES += \
    vendor/custom/fonts/fonts_customization.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/fonts_customization.xml \
    vendor/custom/fonts/Geist-Regular.ttf:$(TARGET_COPY_OUT_PRODUCT)/fonts/Geist-Regular.ttf \
    vendor/custom/fonts/Geist-Italic.ttf:$(TARGET_COPY_OUT_PRODUCT)/fonts/Geist-Italic.ttf \
    vendor/custom/fonts/Geist-Medium.ttf:$(TARGET_COPY_OUT_PRODUCT)/fonts/Geist-Medium.ttf \
    vendor/custom/fonts/Geist-MediumItalic.ttf:$(TARGET_COPY_OUT_PRODUCT)/fonts/Geist-MediumItalic.ttf \
    vendor/custom/fonts/Geist-Bold.ttf:$(TARGET_COPY_OUT_PRODUCT)/fonts/Geist-Bold.ttf \
    vendor/custom/fonts/Geist-BoldItalic.ttf:$(TARGET_COPY_OUT_PRODUCT)/fonts/Geist-BoldItalic.ttf \
    vendor/custom/fonts/GeistSerif-Regular.ttf:$(TARGET_COPY_OUT_PRODUCT)/fonts/GeistSerif-Regular.ttf \
    vendor/custom/fonts/OFL.txt:$(TARGET_COPY_OUT_PRODUCT)/fonts/Geist-OFL.txt

# GMS (set WITH_GMS := false in device config for a Vanilla build)
include vendor/custom/config/pixel.mk

# EPPE
ifneq ($(TARGET_DISABLE_EPPE),true)
# Require all requested packages to exist
$(call enforce-product-packages-exist-internal,$(wildcard device/*/$(CUSTOM_BUILD)/$(TARGET_PRODUCT).mk),product_manifest.xml rild Calendar android.hidl.memory@1.0-impl.vendor vndk_apex_snapshot_package vendor_supplemental_security_patches.xml)
endif

# Lineage-specific file
PRODUCT_COPY_FILES += \
    vendor/custom/config/permissions/privapp-permissions-lineagehw.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-lineagehw.xml

# Google Photos Pixel Exclusive XML
PRODUCT_COPY_FILES += \
    vendor/custom/prebuilt/common/etc/sysconfig/pixel_2016_exclusive.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/sysconfig/pixel_2016_exclusive.xml

# Overlay
PRODUCT_PACKAGE_OVERLAYS += \
    vendor/custom/overlay/common

ifeq ($(TARGET_IS_TABLET),true)
PRODUCT_PACKAGE_OVERLAYS += \
    vendor/custom/overlay/tablet
endif

PRODUCT_PACKAGES += \
    FrameworkOverlayCustom \
    GoogleDialerOverlayCustom \
    SettingsOverlayCustom

# Quick Tap
ifneq ($(TARGET_SUPPORTS_QUICK_TAP),false)
PRODUCT_PACKAGES += \
    ColumbusService
endif

# TouchGesture
PRODUCT_PACKAGES += \
    TouchGestures

# Yugen Wallpaper Effects
PRODUCT_PACKAGES += \
    YugenWallpaperEffects \
    libtensorflowlite_jni \
    libtensorflowlite_gpu_jni

PRODUCT_ARTIFACT_PATH_REQUIREMENT_ALLOWED_LIST += \
    system/lib/libtensorflowlite_jni.so \
    system/lib64/libtensorflowlite_jni.so \
    system/lib/libtensorflowlite_gpu_jni.so \
    system/lib64/libtensorflowlite_gpu_jni.so

# Yugen Backgrounds
PRODUCT_PACKAGES += \
    YugenBackgrounds \
    AxThemePicker

# Yugen Widgets
PRODUCT_PACKAGES += \
    YugenWidgets

# Yugen Updater
PRODUCT_PACKAGES += \
    Updater

PRODUCT_COPY_FILES += \
    vendor/custom/config/permissions/privapp-permissions-custom.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-custom.xml

# Version
include vendor/custom/config/version.mk

# About page device renders (maintained in a separate repo).
YUGEN_DEVICE_IMAGE_DIR := vendor/yugen/device_images
YUGEN_DEVICE_CODENAME := $(shell echo "$(CUSTOM_BUILD)" | tr '[:upper:]' '[:lower:]')
YUGEN_DEVICE_IMAGE := $(firstword \
    $(wildcard $(YUGEN_DEVICE_IMAGE_DIR)/$(YUGEN_DEVICE_CODENAME).webp) \
    $(wildcard $(YUGEN_DEVICE_IMAGE_DIR)/$(YUGEN_DEVICE_CODENAME).png) \
    $(wildcard $(YUGEN_DEVICE_IMAGE_DIR)/$(CUSTOM_BUILD).webp) \
    $(wildcard $(YUGEN_DEVICE_IMAGE_DIR)/$(CUSTOM_BUILD).png))
ifneq ($(strip $(YUGEN_DEVICE_IMAGE)),)
ifeq ($(CUSTOM_BUILD_TYPE),Official)
PRODUCT_COPY_FILES += \
    $(YUGEN_DEVICE_IMAGE):$(TARGET_COPY_OUT_PRODUCT)/etc/yugen/device_images/$(YUGEN_DEVICE_CODENAME)$(suffix $(YUGEN_DEVICE_IMAGE))
endif
endif

# Per-codename configuration.
# CUSTOM_BUILD is the device codename (the product name with the custom_ prefix
# stripped), so a device "custom_fog" automatically picks up
# vendor/custom/config/fog.mk when present. Optional for every device.
$(call inherit-product-if-exists, vendor/custom/config/$(CUSTOM_BUILD).mk)

SOONG_CONFIG_NAMESPACES += lineageGlobalVars
SOONG_CONFIG_lineageGlobalVars += \
    spoof_first_api_level_32

# Soong bool variables
SOONG_CONFIG_lineageGlobalVars_spoof_first_api_level_32 := $(SPOOF_FIRST_API_LEVEL_32)
