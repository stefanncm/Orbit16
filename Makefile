TARGET := iphone:clang:latest:16.0
ARCHS = arm64 arm64e
INSTALL_TARGET_PROCESSES = SpringBoard MobilePhone cameracaptured
# rootless or roothide (the workflow builds both)
THEOS_PACKAGE_SCHEME ?= roothide

include $(THEOS)/makefiles/common.mk

ORBIT16_VERSION := $(shell grep '^Version:' control | cut -d' ' -f2)

TWEAK_NAME = Orbit16 Orbit16Camera
Orbit16_FILES = Tweak.m
Orbit16_CFLAGS = -fobjc-arc -Wno-deprecated-declarations -DORBIT16_VERSION=\"$(ORBIT16_VERSION)\"
Orbit16_FRAMEWORKS = UIKit Foundation AudioToolbox

Orbit16Camera_FILES = Camera.m
Orbit16Camera_CFLAGS = -fobjc-arc
Orbit16Camera_FRAMEWORKS = Foundation AudioToolbox

include $(THEOS_MAKE_PATH)/tweak.mk

SUBPROJECTS += orbit16prefs orbit16helper
include $(THEOS_MAKE_PATH)/aggregate.mk
