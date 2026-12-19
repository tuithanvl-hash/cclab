ARCHS = arm64

include $(THEOS)/makefiles/common.mk

BUNDLE_NAME = CCLab12Prefs

CCLab12Prefs_FILES = CCLabRootListController.m CCLabButtonsController.m
CCLab12Prefs_FRAMEWORKS = UIKit
CCLab12Prefs_LDFLAGS = -undefined dynamic_lookup
CCLab12Prefs_INSTALL_PATH = /Library/PreferenceBundles
CCLab12Prefs_CFLAGS = -fobjc-arc
CCLab12Prefs_RESOURCE_DIRS = Resources

include $(THEOS_MAKE_PATH)/bundle.mk

after-CCLab12Prefs-stage::
	$(ECHO_NOTHING)mkdir -p "$(THEOS_STAGING_DIR)/Library/PreferenceLoader/Preferences"$(ECHO_END)
	$(ECHO_NOTHING)cp "Resources/CCLab12Prefs.plist" "$(THEOS_STAGING_DIR)/Library/PreferenceLoader/Preferences/CCLab12Prefs.plist"$(ECHO_END)
