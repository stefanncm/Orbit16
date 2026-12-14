TARGET := iphone:clang:latest:16.0
ARCHS = arm64 arm64e

include $(THEOS)/makefiles/common.mk

BUNDLE_NAME = Orbit16Prefs
Orbit16Prefs_FILES = O16RootListController.m
Orbit16Prefs_INSTALL_PATH = /Library/PreferenceBundles
Orbit16Prefs_FRAMEWORKS = UIKit UniformTypeIdentifiers
Orbit16Prefs_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/bundle.mk
