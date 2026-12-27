$(call PKG_INIT_BIN,26.06)
$(PKG)_SOURCE:=7z$(subst .,,$($(PKG)_VERSION))-src.tar.xz
$(PKG)_TARBALL_STRIP_COMPONENTS:=0
$(PKG)_HASH:=a4e374c8f864f51df48c2cfd0e1413ec3b2ea030deae852d6a655402ebb61ac4
$(PKG)_SITE:=https://github.com/ip7z/7zip/releases/download/$($(PKG)_VERSION)
### WEBSITE:=https://www.7-zip.org/
### MANPAGE:=https://www.7-zip.org/7z.html
### CHANGES:=https://github.com/ip7z/7zip/releases
### CVSREPO:=https://github.com/ip7z/7zip

$(PKG)_BINARY:=$($(PKG)_DIR)/.build/$(if $(FREETZ_PACKAGE_7ZIP_STATIC),7zzs,7zz)
$(PKG)_TARGET_BINARY:=$($(PKG)_DEST_DIR)/usr/bin/$(if $(FREETZ_PACKAGE_7ZIP_STATIC),7zzs,7zz)
$(PKG)_DEPENDS_ON += $(STDCXXLIB)
$(PKG)_REBUILD_SUBOPTS += FREETZ_STDCXXLIB
$(PKG)_REBUILD_SUBOPTS += FREETZ_PACKAGE_7ZIP_STATIC

$(PKG_SOURCE_DOWNLOAD)
$(PKG_UNPACKED)
$(PKG_CONFIGURED_NOP)

$($(PKG)_BINARY): $($(PKG)_DIR)/.configured
	$(SUBMAKE) -C $(7ZIP_DIR)/CPP/7zip/Bundles/Alone2 -f makefile.gcc \
		O="$(abspath $(7ZIP_DIR)/.build)" \
		PROG=$(if $(FREETZ_PACKAGE_7ZIP_STATIC),7zzs,7zz) \
		CC="$(TARGET_CC)" \
		CXX="$(TARGET_CXX)" \
		MY_ARCH="$(TARGET_CFLAGS)" \
		CFLAGS_EXTRA="$(TARGET_CFLAGS)" \
		CXXFLAGS_EXTRA="$(TARGET_CFLAGS)" \
		MY_LIBS="$(if $(FREETZ_PACKAGE_7ZIP_STATIC),-lgcc)" \
		LDFLAGS="$(if $(FREETZ_PACKAGE_7ZIP_STATIC),-static)"

$($(PKG)_TARGET_BINARY): $($(PKG)_BINARY)
	$(INSTALL_BINARY_STRIP)

$(pkg):

$(pkg)-precompiled: $($(PKG)_TARGET_BINARY)

$(pkg)-clean:
	-$(SUBMAKE) -C $(7ZIP_DIR)/CPP/7zip/Bundles/Alone2 -f makefile.gcc O="$(abspath $(7ZIP_DIR)/.build)" clean
	$(RM) $(7ZIP_DIR)/.build/7zz $(7ZIP_DIR)/.build/7zzs

$(pkg)-uninstall:
	$(RM) $(7ZIP_TARGET_BINARY)

$(PKG_FINISH)
