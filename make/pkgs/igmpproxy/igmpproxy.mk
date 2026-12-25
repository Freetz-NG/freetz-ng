$(call PKG_INIT_BIN, 0.5)
$(PKG)_SOURCE:=$(pkg)-$($(PKG)_VERSION).tar.gz
$(PKG)_HASH:=5f1bc65e51227e96b7bb37695adc50864a7d9ba72063e611dada9b478183f822
$(PKG)_SITE:=https://github.com/igmpproxy/igmpproxy/releases/download/$($(PKG)_VERSION)
### WEBSITE:=https://github.com/igmpproxy/igmpproxy
### CHANGES:=https://github.com/igmpproxy/igmpproxy/releases
### CVSREPO:=https://github.com/igmpproxy/igmpproxy/commits/master
### STEWARD:=fda77

$(PKG)_BINARY:=$($(PKG)_DIR)/src/igmpproxy
$(PKG)_TARGET_BINARY:=$($(PKG)_DEST_DIR)/usr/bin/igmpproxy


$(PKG_SOURCE_DOWNLOAD)
$(PKG_UNPACKED)
$(PKG_CONFIGURED_CONFIGURE)

$($(PKG)_BINARY): $($(PKG)_DIR)/.configured
	$(SUBMAKE) -C $(IGMPPROXY_DIR)

$($(PKG)_TARGET_BINARY): $($(PKG)_BINARY)
	$(INSTALL_BINARY_STRIP)

$(pkg):

$(pkg)-precompiled: $($(PKG)_TARGET_BINARY)


$(pkg)-clean:
	-$(SUBMAKE) -C $(IGMPPROXY_DIR) clean
	$(RM) $(IGMPPROXY_DIR)/.configured

$(pkg)-uninstall:
	$(RM) $(IGMPPROXY_TARGET_BINARY)

$(PKG_FINISH)
