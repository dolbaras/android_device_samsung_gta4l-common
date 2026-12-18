#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := $(call my-dir)

# Apps the Pixel GApps set ships that only work on Pixel phones or with US carriers
# (Google Fi, Verizon device management and app-directed SMS, Sprint, US Cellular
# device management, CBRS, Pixel modem config, Pixel crash detection / Now
# Playing / diagnostics / retail demo). On this
# tablet they cannot work but still take space and, for some, run in the background.
# Also removed: Android Auto, Pixel Buds companion, Pixel Migrate, Android Device Policy,
# Google telemetry, Sound Amplifier, Live Transcribe, print recommendations and the
# Pixel-only adaptive charging adapter (it logged "GoogleBatteryService not found").
# Overriding removes them from the product without editing the GApps package list.
include $(CLEAR_VARS)
LOCAL_MODULE := RemovePackages
LOCAL_MODULE_CLASS := ETC
LOCAL_MODULE_TAGS := optional
LOCAL_SRC_FILES := /dev/null
LOCAL_UNINSTALLABLE_MODULE := true
LOCAL_OVERRIDES_MODULES := \
    AmbientSensePrebuilt \
    AndroidAutoStubPrebuilt \
    AndroidMigratePrebuilt \
    AppDirectedSMSService \
    CarrierWifi \
    CbrsNetworkMonitor \
    ConnMO \
    DCMO \
    DMService \
    DevicePolicyPrebuilt \
    DiagnosticsToolPrebuilt \
    MaestroPrebuilt \
    MyVerizonServices \
    NovaBugreportWrapper \
    OBDM_Permissions \
    PrebuiltGoogleTelemetryTvp \
    RilConfigService \
    SafetyHubPrebuilt \
    Showcase \
    ScribePrebuilt \
    SoundAmplifierPrebuilt \
    SprintDM \
    SprintHM \
    TurboAdapter \
    Tycho \
    GooglePrintRecommendationService \
    USCCDM \
    VZWAPNLib \
    WfcActivation \
    grilservice \
    obdm_stub
include $(BUILD_PREBUILT)
