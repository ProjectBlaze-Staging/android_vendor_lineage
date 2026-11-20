# World APN list (skip if product already installs product/etc/apns-conf.xml)
ifeq ($(filter %:$(TARGET_COPY_OUT_PRODUCT)/etc/apns-conf.xml,$(PRODUCT_COPY_FILES)),)
PRODUCT_PACKAGES += \
    apns-conf.xml
endif

# Telephony packages
PRODUCT_PACKAGES += \
    Stk
