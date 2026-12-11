LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),j3x3g)

include $(CLEAR_VARS)
LOCAL_MODULE := rild
LOCAL_MODULE_OWNER := samsung
LOCAL_SRC_FILES := proprietary/bin/rild
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_CLASS := EXECUTABLES
LOCAL_MULTILIB := 32
LOCAL_STRIP_MODULE := false
LOCAL_PACK_MODULE_RELOCATIONS := false
LOCAL_CHECK_ELF_FILES := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := phoneserver
LOCAL_MODULE_OWNER := samsung
LOCAL_SRC_FILES := proprietary/bin/phoneserver
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_CLASS := EXECUTABLES
LOCAL_MULTILIB := 32
LOCAL_STRIP_MODULE := false
LOCAL_PACK_MODULE_RELOCATIONS := false
LOCAL_CHECK_ELF_FILES := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := libril
LOCAL_MODULE_OWNER := samsung
LOCAL_SRC_FILES := proprietary/lib/libril.so
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MULTILIB := 32
LOCAL_STRIP_MODULE := false
LOCAL_PACK_MODULE_RELOCATIONS := false
LOCAL_CHECK_ELF_FILES := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := librilutils
LOCAL_MODULE_OWNER := samsung
LOCAL_SRC_FILES := proprietary/lib/librilutils.so
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MULTILIB := 32
LOCAL_STRIP_MODULE := false
LOCAL_PACK_MODULE_RELOCATIONS := false
LOCAL_CHECK_ELF_FILES := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := pskey_bt.txt
LOCAL_MODULE_OWNER := samsung
LOCAL_SRC_FILES := proprietary/lib/modules/pskey_bt.txt
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_CLASS := ETC
LOCAL_MODULE_PATH := $(TARGET_OUT)/lib/modules
LOCAL_POST_INSTALL_CMD := \
    ln -sf /lib/modules/sprdwl.ko $(TARGET_OUT)/lib/modules/sprdwl.ko; \
    ln -sf /lib/modules/autotst.ko $(TARGET_OUT)/lib/modules/autotst.ko; \
    ln -sf /lib/modules/mmc_test.ko $(TARGET_OUT)/lib/modules/mmc_test.ko
include $(BUILD_PREBUILT)

endif
