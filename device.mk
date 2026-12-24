# Copyright (C) 2026 AERA Recovery Project contributors
# SPDX-License-Identifier: Apache-2.0

DEVICE_PATH := device/xiaomi/vayu

PRODUCT_SHIPPING_API_LEVEL := 30
PRODUCT_USE_DYNAMIC_PARTITIONS := true

PLATFORM_VERSION := 99.87.36
PLATFORM_VERSION_LAST_STABLE := $(PLATFORM_VERSION)
PLATFORM_SECURITY_PATCH := 2099-12-31
VENDOR_SECURITY_PATCH := $(PLATFORM_SECURITY_PATCH)

PRODUCT_CHECK_PREBUILT_MAX_PAGE_SIZE := false

PRODUCT_COPY_FILES += \
    system/core/libprocessgroup/profiles/task_profiles.json:recovery/root/system/etc/task_profiles.json

PRODUCT_PACKAGES += \
    qcom_decrypt \
    qcom_decrypt_fbe \
    aera-browser-jail \
    lpflash \
    lpmake \
    lpunpack

PRODUCT_PACKAGES += libion

PRODUCT_SOONG_NAMESPACES += \
    $(DEVICE_PATH)

PRODUCT_EXTRA_RECOVERY_KEYS += \
    vendor/recovery/security/miui

$(call inherit-product, $(DEVICE_PATH)/aera_vayu.mk)
