# Toggle GMS/Pixel apps (set to false in device config for a Vanilla build)
WITH_GMS ?= true

# PixelSetupWizardOverlay
PRODUCT_PACKAGES += \
	PixelSetupWizardOverlayExpressive

# Pixel Clocks
$(call inherit-product, vendor/pixel/clocks/products/clocks.mk)

# Pixel GMS
ifeq ($(WITH_GMS),true)
CUSTOM_PACKAGE_TYPE := GMS
$(call inherit-product, vendor/pixel/gms/products/gms.mk)
PRODUCT_PRODUCT_PROPERTIES += ro.custom.gms=true
else
CUSTOM_PACKAGE_TYPE := Vanilla
PRODUCT_PRODUCT_PROPERTIES += ro.custom.gms=false
endif

# Pixel GSans
$(call inherit-product, vendor/pixel/gsans/products/gsans.mk)

# Pixel Launcher
# Set TARGET_USES_PIXEL_LAUNCHER := true in the device product makefile before
# inheriting vendor/custom/config/common*.mk to ship Pixel Launcher instead of
# Launcher3. Pixel Launcher requires GMS; Vanilla builds fall back to Launcher3.
TARGET_USES_PIXEL_LAUNCHER ?= false

ifeq ($(TARGET_USES_PIXEL_LAUNCHER),true)
ifeq ($(WITH_GMS),true)
$(call inherit-product, vendor/pixel/launcher/products/launcher.mk)

# common_mobile.mk adds Launcher3 before this file is inherited.
PRODUCT_PACKAGES := $(filter-out Launcher3QuickStep Launcher3QuickStepGo Launcher3Overlay,$(PRODUCT_PACKAGES))
PRODUCT_DEXPREOPT_SPEED_APPS := $(filter-out Launcher3QuickStep Launcher3QuickStepGo,$(PRODUCT_DEXPREOPT_SPEED_APPS))
else
$(warning TARGET_USES_PIXEL_LAUNCHER=true requires WITH_GMS=true; using Launcher3)
endif
endif

# Pixel Sounds
$(call inherit-product, vendor/pixel/sounds/products/sounds.mk)

# Pixel ThemePicker
# Set WITH_PIXEL_THEMEPICKER := true to use Google's WallpaperPickerGoogleRelease.
# Default is false so the AOSP/Yugen ThemePicker is used while keeping Pixel wallpapers.
WITH_PIXEL_THEMEPICKER ?= false
$(call inherit-product, vendor/pixel/themepicker/products/themepicker.mk)
ifneq ($(WITH_PIXEL_THEMEPICKER),true)
PRODUCT_PACKAGES := $(filter-out WallpaperPickerGoogleRelease,$(PRODUCT_PACKAGES))
endif
