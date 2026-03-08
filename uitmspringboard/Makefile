INSTALL_TARGET_PROCESSES = SpringBoard


include $(THEOS)/makefiles/common.mk

TWEAK_NAME = UITMSpringBoard

UITMSpringBoard_PRIVATE_FRAMEWORKS = SpringBoard SpringBoardUI SpringBoardUIServices SpringBoardServices SpringBoardFoundation BaseBoard Celestial

UITMSpringBoard_FILES = UITMVolumeHUD.xm UITMRingerHUD.xm UITMWidget.x
UITMSpringBoard_CFLAGS = -fobjc-arc -Wno-error

include $(THEOS_MAKE_PATH)/tweak.mk
