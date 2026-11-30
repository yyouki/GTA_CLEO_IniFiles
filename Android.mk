LOCAL_PATH := $(call my-dir)

include $(CLEAR_VARS)
LOCAL_CPP_EXTENSION := .cpp .cc
LOCAL_MODULE := CLEO_IniFiles
LOCAL_SRC_FILES := main.cpp mod/logger.cpp

# ARMv7-specific ABI option; do not pass it to AArch64.
ifeq ($(TARGET_ARCH_ABI),armeabi-v7a)
    LOCAL_CFLAGS += -mfloat-abi=softfp
else ifeq ($(TARGET_ARCH_ABI),arm64-v8a)
    # AArch64 uses its standard floating-point ABI.
else
    $(error Unsupported Android ABI: $(TARGET_ARCH_ABI))
endif

LOCAL_CFLAGS += -O2 -DNDEBUG -std=c++17
LOCAL_C_INCLUDES += $(LOCAL_PATH)/include
LOCAL_LDLIBS += -llog
include $(BUILD_SHARED_LIBRARY)
