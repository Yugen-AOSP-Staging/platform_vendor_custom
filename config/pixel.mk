# Toggle GMS/Pixel apps (set to false in device config for a Vanilla build)
WITH_GMS ?= true

# Pixel GMS
ifeq ($(WITH_GMS),true)
CUSTOM_PACKAGE_TYPE := GMS
$(call inherit-product, vendor/pixel/gms/products/gms.mk)
PRODUCT_PRODUCT_PROPERTIES += ro.custom.gms=true
else
CUSTOM_PACKAGE_TYPE := Vanilla
PRODUCT_PRODUCT_PROPERTIES += ro.custom.gms=false
endif

# SetupWizard
# Drop any GMS SetupWizard packages and use ours.
PRODUCT_PACKAGES := $(filter-out %SetupWizard%,$(PRODUCT_PACKAGES))
PRODUCT_PACKAGES += YugenSetupWizard

# Pixel Sounds
$(call inherit-product, vendor/pixel/sounds/products/sounds.mk)

