TARGET := iphone:clang:latest:12.0
ARCHS := arm64

INSTALL_TARGET_PROCESSES = SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = CCLab12

CCLab12_FILES = Tweak.xm
CCLab12_FRAMEWORKS = UIKit Foundation
CCLab12_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk

SUBPROJECTS += prefs
include $(THEOS_MAKE_PATH)/aggregate.mk
