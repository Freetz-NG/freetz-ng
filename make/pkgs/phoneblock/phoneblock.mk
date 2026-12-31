$(call PKG_INIT_BIN, 2.0.3)
$(PKG)_SOURCE_DOWNLOAD_NAME:=dongle-v$($(PKG)_VERSION).tar.gz
$(PKG)_SOURCE:=$(pkg)-$($(PKG)_VERSION).tar.gz
$(PKG)_HASH:=64cd89bbce9353ce222b910546008b0722795359e2f8e593ecabe8cc943ded0b
$(PKG)_SITE:=https://github.com/haumacher/phoneblock/archive/refs/tags
### WEBSITE:=https://phoneblock.net/
### MANPAGE:=https://github.com/haumacher/phoneblock/tree/master/phoneblock-dongle
### CHANGES:=https://github.com/haumacher/phoneblock/releases
### CVSREPO:=https://github.com/haumacher/phoneblock

$(PKG)_SRC_DIR:=$($(PKG)_DIR)/phoneblock-dongle/firmware
$(PKG)_BUILD_DIR:=$($(PKG)_SRC_DIR)/build/linux-host

$(PKG)_BINARY:=$($(PKG)_BUILD_DIR)/phoneblock-dongle
$(PKG)_TARGET_BINARY:=$($(PKG)_DEST_DIR)/usr/bin/phoneblock-dongle

$(PKG)_WEB_DIR:=$($(PKG)_BUILD_DIR)/web
$(PKG)_TARGET_WEB_DIR:=$($(PKG)_DEST_DIR)/usr/share/phoneblock/web

$(PKG)_DEPENDS_ON += curl openssl libcjson libsrtp2 libmicrohttpd

$(PKG)_REBUILD_SUBOPTS += FREETZ_OPENSSL_SHORT_VERSION

# PhoneBlock keeps blocklists, call list and recordings here (RAM).
$(PKG)_DATA_DIR:=/var/tmp/phoneblock


$(PKG_SOURCE_DOWNLOAD)
$(PKG_UNPACKED)
$(PKG_CONFIGURED_NOP)

$($(PKG)_BINARY): $($(PKG)_DIR)/.configured
	$(SUBMAKE) -C $(PHONEBLOCK_SRC_DIR)/linux \
		CC="$(TARGET_CC)" \
		AR="$(TARGET_AR)" \
		CFLAGS="$(TARGET_CFLAGS)" \
		LDFLAGS="$(TARGET_LDFLAGS)" \
		PKG_CONFIG_PATH="$(TARGET_MAKE_PATH)/../lib/pkgconfig" \
		PKG_CONFIG_LIBDIR="$(TARGET_MAKE_PATH)/../lib/pkgconfig" \
		PHONEBLOCK_VERSION="$(PHONEBLOCK_VERSION)" \
		PHONEBLOCK_DATA_DIR="$(PHONEBLOCK_DATA_DIR)" \
		phoneblock_linux

$($(PKG)_TARGET_BINARY): $($(PKG)_BINARY)
	$(INSTALL_BINARY_STRIP)
	mkdir -p $(PHONEBLOCK_TARGET_WEB_DIR)
	cp -a $(PHONEBLOCK_WEB_DIR)/. $(PHONEBLOCK_TARGET_WEB_DIR)/

$(pkg):

$(pkg)-precompiled: $($(PKG)_TARGET_BINARY)


$(pkg)-clean:
	-$(SUBMAKE) -C $(PHONEBLOCK_SRC_DIR)/linux clean
	$(RM) -r $(PHONEBLOCK_WEB_DIR)

$(pkg)-uninstall:
	$(RM) -r $(PHONEBLOCK_TARGET_BINARY) $(PHONEBLOCK_TARGET_WEB_DIR)

$(PKG_FINISH)
