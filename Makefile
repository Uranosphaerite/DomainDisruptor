ARCHS = arm64

TARGET := iphone:clang:latest:7.0

MODULES = jailed
include $(THEOS)/makefiles/common.mk

TWEAK_NAME = DomainDisruptor
DISPLAY_NAME = DomainDisruptor
BUNDLE_ID = com.uranosphaerite.domaindisruptor

DomainDisruptor_FILES = Tweak.xm

include $(THEOS_MAKE_PATH)/tweak.mk
