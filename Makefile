export ARCHS           = armv7 armv7s arm64 arm64e
export TARGET          = iphone:12.4:5.0
export PACKAGE_VERSION = 1.5.0

include $(THEOS)/makefiles/common.mk

SUBPROJECTS += tweak
SUBPROJECTS += settings

include $(THEOS_MAKE_PATH)/aggregate.mk

# launchd refuses to load a plist not owned by root, and files copied from
# layout/ keep the owner of the checkout.
before-package::
	$(ECHO_NOTHING)$(FAKEROOT) chown -R 0:0 "$(THEOS_STAGING_DIR)"$(ECHO_END)
