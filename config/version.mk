CUSTOM_PLATFORM_VERSION := 1.0-BETA

CUSTOM_VERSION := $(CUSTOM_BUILD)-$(CUSTOM_PLATFORM_VERSION)
CUSTOM_VERSION_PROP := seventeen

# YugenProject Platform Version
# {CUSTOM_BUILD_DATE} is expanded at build.prop generation time from BUILD_DATETIME_FILE
# so product config stays stable across builds and avoids Soong/Kati regeneration.
PRODUCT_PRODUCT_PROPERTIES += \
    ro.custom.build.date={CUSTOM_BUILD_DATE} \
    ro.custom.device=$(CUSTOM_BUILD) \
    ro.custom.version=YugenProject_$(CUSTOM_VERSION)-{CUSTOM_BUILD_DATE} \
    net.yugenproject.version=$(CUSTOM_VERSION_PROP)

# Updater
ifeq ($(IS_OFFICIAL),true)
    PRODUCT_PRODUCT_PROPERTIES += \
        net.yugenproject.build_type=ci
endif
