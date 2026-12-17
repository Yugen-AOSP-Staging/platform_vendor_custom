CUSTOM_PLATFORM_VERSION := 1.0-BETA

# Build type: set IS_OFFICIAL := true in the device product makefile for official builds.
IS_OFFICIAL ?= false
ifeq ($(IS_OFFICIAL),true)
    CUSTOM_BUILD_TYPE := Official
else
    CUSTOM_BUILD_TYPE := Unofficial
endif

# Maintainer name: set YUGEN_MAINTAINER := <name> in the device product makefile.
YUGEN_MAINTAINER ?= Unknown
YUGEN_MAINTAINER := $(patsubst "%",%,$(strip $(YUGEN_MAINTAINER)))

CUSTOM_VERSION := $(CUSTOM_BUILD)-$(CUSTOM_PLATFORM_VERSION)
CUSTOM_VERSION_PROP := seventeen

# YugenProject Platform Version
# {CUSTOM_BUILD_DATE} is expanded at build.prop generation time from BUILD_DATETIME_FILE
# so product config stays stable across builds and avoids Soong/Kati regeneration.
PRODUCT_PRODUCT_PROPERTIES += \
    ro.custom.build.date={CUSTOM_BUILD_DATE} \
    ro.custom.build_type=$(CUSTOM_BUILD_TYPE) \
    ro.custom.device=$(CUSTOM_BUILD) \
    ro.custom.maintainer=$(YUGEN_MAINTAINER) \
    ro.custom.version=YugenProject_$(CUSTOM_VERSION)-{CUSTOM_BUILD_DATE} \
    net.yugenproject.version=$(CUSTOM_VERSION_PROP)

# Updater
ifeq ($(IS_OFFICIAL),true)
    PRODUCT_PRODUCT_PROPERTIES += \
        net.yugenproject.build_type=ci
endif
