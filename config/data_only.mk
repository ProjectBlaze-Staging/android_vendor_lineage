# World APN list (skip on GSI targets where gsi_product.mk already installs apns-conf.xml)
ifneq ($(TARGET_EXCLUDE_APNS_CONF),true)
PRODUCT_PACKAGES += \
    apns-conf.xml
endif

# Telephony packages
PRODUCT_PACKAGES += \
    Stk
