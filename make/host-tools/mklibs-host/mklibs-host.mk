$(call TOOLS_INIT, 0.1.47)
$(PKG)_SOURCE:=mklibs_$($(PKG)_VERSION).tar.xz
$(PKG)_HASH:=56100f29c0dc876b8c3109f4a4b9fa0e62a55d96439d20256ec6f54039a44d4b
$(PKG)_SITE:=@DEBIAN/mklibs
### WEBSITE:=https://packages.debian.org/sid/mklibs
### MANPAGE:=https://manpages.debian.org/unstable/mklibs/mklibs.1.html
### CHANGES:=https://salsa.debian.org/installer-team/mklibs/blob/master/debian/changelog
### CVSREPO:=https://github.com/openwrt/openwrt/tree/master/tools/mklibs
### STEWARD:=fda77

$(PKG)_DEPENDS_ON+=python3-host

$(PKG)_SCRIPT:=$($(PKG)_DIR)/src/mklibs
$(PKG)_TARGET_SCRIPT:=$(TOOLS_DIR)/mklibs

$(PKG)_READELF_BINARY:=$($(PKG)_DIR)/src/mklibs-readelf/mklibs-readelf
$(PKG)_READELF_TARGET_BINARY:=$(TOOLS_DIR)/mklibs-readelf

$(PKG)_CONFIGURE_PRE_CMDS += $(AUTORECONF)


$(TOOLS_SOURCE_DOWNLOAD)
$(TOOLS_UNPACKED)
$(TOOLS_CONFIGURED_CONFIGURE)

$($(PKG)_SCRIPT): $($(PKG)_DIR)/.unpacked

$($(PKG)_READELF_BINARY): $($(PKG)_DIR)/.configured
	$(TOOLS_SUBMAKE) -C $(MKLIBS_HOST_DIR) \
		CC="$(TOOLS_CC)" \
		CXX="$(TOOLS_CXX)" \
		CFLAGS="$(TOOLS_CFLAGS)" \
		LDFLAGS="$(TOOLS_LDFLAGS)" \
		all

$($(PKG)_TARGET_SCRIPT): $($(PKG)_SCRIPT)
	$(INSTALL_FILE)

$($(PKG)_READELF_TARGET_BINARY): $($(PKG)_READELF_BINARY)
	$(INSTALL_FILE)

$(pkg)-precompiled: $($(PKG)_TARGET_SCRIPT) $($(PKG)_READELF_TARGET_BINARY)


$(pkg)-clean:
	-$(MAKE) -C $(MKLIBS_HOST_DIR) clean

$(pkg)-dirclean:
	$(RM) -r $(MKLIBS_HOST_DIR)

$(pkg)-distclean: $(pkg)-dirclean
	$(RM) -r $(MKLIBS_HOST_TARGET_SCRIPT) $(MKLIBS_HOST_READELF_TARGET_BINARY)

$(TOOLS_FINISH)
