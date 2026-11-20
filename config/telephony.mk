# GMS
ifeq ($(WITH_GMS),true)
WITH_GMS_COMMS_SUITE := true
endif

# Sensitive Phone Numbers list
PRODUCT_PACKAGES += \
    sensitive_pn.xml

# World APN list (skip if product already installs product/etc/apns-conf.xml)
ifeq ($(filter %:$(TARGET_COPY_OUT_PRODUCT)/etc/apns-conf.xml,$(PRODUCT_COPY_FILES)),)
PRODUCT_PACKAGES += \
    apns-conf.xml
endif

# Telephony packages
PRODUCT_PACKAGES += \
    messaging \
    Stk

# Default ringtone
PRODUCT_PRODUCT_PROPERTIES += \
    ro.config.ringtone=Orion.ogg

# Tethering - allow without requiring a provisioning app
# (for devices that check this)
PRODUCT_PRODUCT_PROPERTIES += \
    net.tethering.noprovisioning=true

# Disable mobile data by default unless Blaze overrides it
ifeq ($(wildcard vendor/blaze/config/blaze_base.mk),)
PRODUCT_PRODUCT_PROPERTIES += \
    ro.com.android.mobiledata=false
endif
