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
#$(call inherit-product, vendor/pixel/launcher/products/launcher.mk)

# Pixel Sounds
$(call inherit-product, vendor/pixel/sounds/products/sounds.mk)

# Pixel ThemePicker
$(call inherit-product, vendor/pixel/themepicker/products/themepicker.mk)
