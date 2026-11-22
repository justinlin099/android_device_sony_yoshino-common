LOCAL_PATH := $(call my-dir)

# Package aliases as Unix symlinks to the installed EGL binaries.
adreno_lib_aliases := libGLESv2_adreno.so libq3dtools_adreno.so
adreno_lib64_aliases := eglSubDriverAndroid.so libEGL_adreno.so libGLESv1_CM_adreno.so \
    libGLESv2_adreno.so libq3dtools_adreno.so libq3dtools_esx.so

define install-adreno-alias
$(TARGET_OUT_VENDOR)/$(1)/$(2): $(TARGET_OUT_VENDOR)/$(1)/egl/$(2)
	$$(hide) mkdir -p $$(dir $$@)
	$$(hide) ln -sf egl/$(2) $$@

ALL_DEFAULT_INSTALLED_MODULES += $(TARGET_OUT_VENDOR)/$(1)/$(2)
endef

$(foreach lib,$(adreno_lib_aliases),$(eval $(call install-adreno-alias,lib,$(lib))))
$(foreach lib,$(adreno_lib64_aliases),$(eval $(call install-adreno-alias,lib64,$(lib))))
