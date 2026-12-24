# Copyright (C) 2026 AERA Recovery Project contributors
# SPDX-License-Identifier: Apache-2.0

$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)
$(call inherit-product, vendor/twrp/config/common.mk)
$(call inherit-product, device/xiaomi/vayu/device.mk)

PRODUCT_DEVICE := vayu
PRODUCT_NAME := twrp_vayu
PRODUCT_BRAND := POCO
PRODUCT_MODEL := M2102J20SG
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_RELEASE_NAME := vayu
PRODUCT_GMS_CLIENTID_BASE := android-xiaomi
