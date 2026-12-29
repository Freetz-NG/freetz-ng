$(call PKG_INIT_LIB, 2.6.0)
$(PKG)_LIB_VERSION:=1
$(PKG)_SOURCE_DOWNLOAD_NAME:=v$($(PKG)_VERSION).tar.gz
$(PKG)_SOURCE:=libsrtp-$($(PKG)_VERSION).tar.gz
$(PKG)_HASH:=bf641aa654861be10570bfc137d1441283822418e9757dc71ebb69a6cf84ea6b
$(PKG)_SITE:=https://github.com/cisco/libsrtp/archive/refs/tags
### WEBSITE:=https://github.com/cisco/libsrtp
### CHANGES:=https://github.com/cisco/libsrtp/releases
### CVSREPO:=https://github.com/cisco/libsrtp

$(PKG)_CATEGORY_LIBS:=Networking

$(PKG)_LIBNAME:=libsrtp2.so.$($(PKG)_LIB_VERSION)
$(PKG)_BINARY:=$($(PKG)_DIR)/$($(PKG)_LIBNAME)
$(PKG)_STAGING_BINARY:=$(TARGET_TOOLCHAIN_STAGING_DIR)/usr/lib/$($(PKG)_LIBNAME)
$(PKG)_TARGET_BINARY:=$($(PKG)_TARGET_DIR)/$($(PKG)_LIBNAME)

$(PKG)_CONFIGURE_OPTIONS += --disable-debug-logging
$(PKG)_CONFIGURE_OPTIONS += --disable-log-stdout


$(PKG_SOURCE_DOWNLOAD)
$(PKG_UNPACKED)
$(PKG_CONFIGURED_CONFIGURE)

$($(PKG)_BINARY): $($(PKG)_DIR)/.configured
	$(SUBMAKE) -C $(LIBSRTP2_DIR) shared_library

$($(PKG)_STAGING_BINARY): $($(PKG)_BINARY)
	$(SUBMAKE) -C $(LIBSRTP2_DIR) \
		DESTDIR="$(TARGET_TOOLCHAIN_STAGING_DIR)" \
		install
	$(PKG_FIX_LIBTOOL_LA) \
		$(TARGET_TOOLCHAIN_STAGING_DIR)/usr/lib/pkgconfig/libsrtp2.pc

$($(PKG)_TARGET_BINARY): $($(PKG)_STAGING_BINARY)
	$(INSTALL_LIBRARY_STRIP)

$(pkg): $($(PKG)_STAGING_BINARY)

$(pkg)-precompiled: $($(PKG)_TARGET_BINARY)


$(pkg)-clean:
	-$(SUBMAKE) -C $(LIBSRTP2_DIR) clean
	$(RM) -r \
		$(TARGET_TOOLCHAIN_STAGING_DIR)/usr/lib/libsrtp2.* \
		$(TARGET_TOOLCHAIN_STAGING_DIR)/usr/lib/pkgconfig/libsrtp2.pc \
		$(TARGET_TOOLCHAIN_STAGING_DIR)/usr/include/srtp2

$(pkg)-uninstall:
	$(RM) $(LIBSRTP2_TARGET_DIR)/libsrtp2.so*

$(PKG_FINISH)
