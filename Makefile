ifeq ($(THEOS_PACKAGE_SCHEME),rootless)
	ARCHS = arm64 arm64e
	TARGET = iphone:clang:latest:15.0
else
	ARCHS = armv7 armv7s arm64 arm64e
	TARGET = iphone:clang:latest:7.0
endif

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = UITimeMachine

UITimeMachine_FILES = Tweak.x
UITimeMachine_CFLAGS = -fobjc-arc -Wno-error

include $(THEOS_MAKE_PATH)/tweak.mk
SUBPROJECTS += uitmsettings
SUBPROJECTS += uitmspringboard
SUBPROJECTS += uitmwidget
# SUBPROJECTS += appnone
include $(THEOS_MAKE_PATH)/aggregate.mk
