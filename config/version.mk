CUSTOM_PLATFORM_VERSION := 1.0-BETA

# Official/unofficial build type: set YUGEN_BUILD_TYPE := OFFICIAL (or
# IS_OFFICIAL := true) in the device product makefile BEFORE inheriting
# vendor/custom/config/common*.mk. Defaults to UNOFFICIAL.
ifeq ($(strip $(IS_OFFICIAL)),true)
    YUGEN_BUILD_TYPE := OFFICIAL
endif
YUGEN_BUILD_TYPE ?= UNOFFICIAL
ifneq ($(filter OFFICIAL Official official,$(strip $(YUGEN_BUILD_TYPE))),)
    CUSTOM_BUILD_TYPE := Official
else
    CUSTOM_BUILD_TYPE := Unofficial
endif

# Maintainer name: set YUGEN_MAINTAINER := <name> in the device product
# makefile BEFORE inheriting vendor/custom/config/common*.mk.
YUGEN_MAINTAINER ?= Unknown
YUGEN_MAINTAINER := $(patsubst "%",%,$(strip $(YUGEN_MAINTAINER)))

# Device info shown on the About page specs grid. Set these in the device
# product makefile BEFORE inheriting vendor/custom/config/common*.mk.
# Empty values fall back to runtime detection in Settings.
YUGEN_PROCESSOR ?=
YUGEN_SCREEN_SIZE ?=
YUGEN_CAMERA_FRONT_INFO ?=
YUGEN_CAMERA_REAR_INFO ?=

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
    ro.custom.processor=$(YUGEN_PROCESSOR) \
    ro.custom.screen_size=$(YUGEN_SCREEN_SIZE) \
    ro.custom.camera_front=$(YUGEN_CAMERA_FRONT_INFO) \
    ro.custom.camera_rear=$(YUGEN_CAMERA_REAR_INFO) \
    ro.custom.version=YugenProject_$(CUSTOM_VERSION)-{CUSTOM_BUILD_DATE} \
    net.yugenproject.version=$(CUSTOM_VERSION_PROP)
