#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/motorola/cybert

# Enable updating of APEXes
$(call inherit-product, $(SRC_TARGET_DIR)/product/updatable_apex.mk)

# A/B
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/generic_ramdisk.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/launch_with_vendor_ramdisk.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/vabc_features.mk)

PRODUCT_PACKAGES += \
    update_engine \
    update_engine_sideload \
    update_verifier

PRODUCT_PACKAGES += \
    checkpoint_gc \
    otapreopt_script

# API levels
PRODUCT_SHIPPING_API_LEVEL := 35

# HIDL (required by init.mt6897.rc wait_for_prop hwservicemanager.ready)
PRODUCT_HIDL_ENABLED := true

# fastbootd & recovery
PRODUCT_PACKAGES += \
    android.hardware.boot-service.default_recovery \
    android.hardware.fastboot@1.1-impl-mock \
    android.hardware.health-service.example_recovery \
    e2fsck.vendor_ramdisk \
    fastbootd \
    fsck.f2fs.vendor_ramdisk \
    linker.vendor_ramdisk \
    resize2fs.vendor_ramdisk \
    tune2fs.vendor_ramdisk

# Kernel
PRODUCT_ENABLE_UFFD_GC := true

# Partitions
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Product characteristics
PRODUCT_CHARACTERISTICS := nosdcard

# Overlays
PRODUCT_ENFORCE_RRO_TARGETS := *

PRODUCT_PACKAGES += \
    FrameworkResOverlayCybert \
    SettingsResOverlayCybert \
    SystemUIOverlayCybert \
    TetheringConfigOverlay \
    WifiOverlay \
    EuiccOverlay \
    SecureElementOverlayCybert \
    LineageApertureOverlayCybert

# Init scripts
PRODUCT_PACKAGES += \
    aee_exp.sh \
    apanic_annotate.sh \
    apanic_copy.sh \
    apanic_mtk.sh \
    apanic_save.sh \
    hardware_revisions.sh \
    hardware_status.sh \
    init.insmod.sh \
    init.mmi.attest_model.sh \
    init.mmi.backup.trustlet.sh \
    init.mmi.block_perm.sh \
    init.mmi.boot.sh \
    init.mmi.cap.sh \
    init.mmi.clean_mbrain.sh \
    init.mmi.modem-rfs.sh \
    init.mmi.shutdown.sh \
    init.mmi.touch.sh \
    init.mmi.usb.sh \
    init.oem.fingerprint2.sh \
    init.oem.hw.sh \
    init.pstore_blk.sh \
    mot_rkp_csr_extraction.sh \
    pstore_annotate.sh

# Init configs & rc files
PRODUCT_PACKAGES += \
    fstab.enableswap \
    fstab.mt6897 \
    factory_init.connectivity.common.rc \
    factory_init.connectivity.rc \
    factory_init.project.rc \
    factory_init.rc \
    init.aee.rc \
    init.cgroup.rc \
    init.connectivity.common.rc \
    init.connectivity.rc \
    init_conninfra.rc \
    init.mmi.backup.trustlet.rc \
    init.mmi.chipset.rc \
    init.mmi.overlay.rc \
    init.mmi.rc \
    init.mmi.tcmd.rc \
    init.mmi.usb.configfs.rc \
    init.modem.rc \
    init.mt6897.power.rc \
    init.mt6897.rc \
    init.mt6897.usb.rc \
    init.mtkgki.rc \
    init.project.rc \
    init.pstore.rc \
    init.recovery.mt6897.rc \
    init.sensor_2_0.rc \
    init.vendor.st21nfc.rc \
    meta_init.connectivity.common.rc \
    meta_init.connectivity.rc \
    meta_init.modem.rc \
    meta_init.project.rc \
    meta_init.rc \
    meta_init.vendor.rc \
    multi_init.rc \
    ueventd.mt6897.rc

PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/init/fstab.mt6897:$(TARGET_COPY_OUT_VENDOR_RAMDISK)/first_stage_ramdisk/fstab.mt6897 \
    $(DEVICE_PATH)/configs/powerhint.json:$(TARGET_COPY_OUT_VENDOR)/etc/powerhint.json \
    $(DEVICE_PATH)/configs/nfcee_access.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/nfcee_access.xml \
    $(DEVICE_PATH)/configs/felica_docomo/common.cfg:$(TARGET_COPY_OUT_PRODUCT)/etc/felica/common.cfg \
    $(DEVICE_PATH)/configs/felica_docomo/mfm.cfg:$(TARGET_COPY_OUT_PRODUCT)/etc/felica/mfm.cfg \
    $(DEVICE_PATH)/configs/felica_docomo/mfs.cfg:$(TARGET_COPY_OUT_PRODUCT)/etc/felica/mfs.cfg \
    $(DEVICE_PATH)/configs/media/media_profiles.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_profiles.xml \
    $(DEVICE_PATH)/configs/media/media_profiles_vendor.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_profiles_vendor.xml

# Permissions
PRODUCT_COPY_FILES += $(foreach f,\
    android.hardware.bluetooth.xml \
    android.hardware.bluetooth_le.xml \
    android.hardware.camera.concurrent.xml \
    android.hardware.camera.flash-autofocus.xml \
    android.hardware.camera.front.xml \
    android.hardware.camera.full.xml \
    android.hardware.camera.raw.xml \
    android.hardware.fingerprint.xml \
    android.hardware.hardware_keystore.xml \
    android.hardware.keystore.app_attest_key.xml \
    android.hardware.location.gps.xml \
    android.hardware.nfc.hce.xml \
    android.hardware.nfc.hcef.xml \
    android.hardware.nfc.uicc.xml \
    android.hardware.nfc.xml \
    android.hardware.opengles.aep.xml \
    android.hardware.se.omapi.uicc.xml \
    android.hardware.sensor.accelerometer.xml \
    android.hardware.sensor.compass.xml \
    android.hardware.sensor.dynamic.head_tracker.xml \
    android.hardware.sensor.gyroscope.xml \
    android.hardware.sensor.light.xml \
    android.hardware.sensor.proximity.xml \
    android.hardware.sensor.stepcounter.xml \
    android.hardware.sensor.stepdetector.xml \
    android.hardware.telephony.gsm.xml \
    android.hardware.telephony.ims.xml \
    android.hardware.touchscreen.multitouch.jazzhand.xml \
    android.hardware.usb.accessory.xml \
    android.hardware.usb.host.xml \
    android.hardware.vulkan.compute-0.xml \
    android.hardware.vulkan.level-1.xml \
    android.hardware.vulkan.version-1_3.xml \
    android.hardware.wifi.direct.xml \
    android.hardware.wifi.passpoint.xml \
    android.hardware.wifi.xml \
    android.software.device_id_attestation.xml \
    android.software.ipsec_tunnels.xml \
    android.software.midi.xml \
    android.software.opengles.deqp.level-2023-03-01.xml \
    android.software.sip.voip.xml \
    android.software.verified_boot.xml \
    android.software.vulkan.deqp.level-2023-03-01.xml,\
    $(if $(wildcard frameworks/native/data/etc/$(f)),frameworks/native/data/etc/$(f):$(TARGET_COPY_OUT_VENDOR)/etc/permissions/$(f)))

PRODUCT_COPY_FILES += $(foreach f,\
    android.hardware.telephony.euicc.xml \
    android.hardware.telephony.euicc.mep.xml \
    android.hardware.telephony.ims.singlereg.xml,\
    $(if $(wildcard frameworks/native/data/etc/$(f)),frameworks/native/data/etc/$(f):$(TARGET_COPY_OUT_PRODUCT)/etc/permissions/$(f)))

PRODUCT_VENDOR_LINKER_CONFIG_FRAGMENTS += \
    $(DEVICE_PATH)/configs/linker.config.json

# SELinux
PRODUCT_PUBLIC_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/product/public
PRODUCT_PRIVATE_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/product/private

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(DEVICE_PATH)

# Inherit the proprietary files
$(call inherit-product, vendor/motorola/cybert/cybert-vendor.mk)
