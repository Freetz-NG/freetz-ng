$(call PKG_INIT_BIN,26.07)
$(PKG)_SOURCE:=7z$(subst .,,$($(PKG)_VERSION))-src.tar.xz
$(PKG)_HASH:=f1ed25ecc098873afa6de38ebc19c796920f43b28521cd93019a4141da9bebe7
$(PKG)_SITE:=https://github.com/ip7z/7zip/releases/download/$($(PKG)_VERSION)
### WEBSITE:=https://www.7-zip.org/
### MANPAGE:=https://www.7-zip.org/7z.html
### CHANGES:=https://github.com/ip7z/7zip/releases
### CVSREPO:=https://github.com/ip7z/7zip

$(PKG)_TARBALL_STRIP_COMPONENTS:=0

$(PKG)_COMPILE_DIR:=$($(PKG)_DIR)/CPP/7zip/Bundles/Alone2
$(PKG)_BINARY_FILE:=7zip

$(PKG)_BINARY:=$($(PKG)_COMPILE_DIR)/_o/$($(PKG)_BINARY_FILE)
$(PKG)_TARGET_BINARY:=$($(PKG)_DEST_DIR)/usr/bin/$($(PKG)_BINARY_FILE)

$(PKG)_DEPENDS_ON += $(STDCXXLIB)
$(PKG)_REBUILD_SUBOPTS += FREETZ_STDCXXLIB
$(PKG)_REBUILD_SUBOPTS += FREETZ_PACKAGE_7ZIP_STATIC


$(PKG_SOURCE_DOWNLOAD)
$(PKG_UNPACKED)
$(PKG_CONFIGURED_NOP)

$($(PKG)_BINARY): $($(PKG)_DIR)/.configured
	$(SUBMAKE) -C $(7ZIP_COMPILE_DIR) -f makefile.gcc PROG=$(7ZIP_BINARY_FILE) \
		CC="$(TARGET_CC)" \
		CXX="$(TARGET_CXX)" \
		CFLAGS_WARN_WALL="-Wall -Wextra" \
		CFLAGS_BASE_LIST="-c $(TARGET_CFLAGS)" \
		MY_ARCH="$(TARGET_CFLAGS)" \
		MY_LIBS="$(if $(FREETZ_PACKAGE_7ZIP_STATIC),-lgcc)" \
		LDFLAGS="$(if $(FREETZ_PACKAGE_7ZIP_STATIC),-static)"

$($(PKG)_TARGET_BINARY): $($(PKG)_BINARY)
	$(INSTALL_BINARY_STRIP)

$(pkg):

$(pkg)-precompiled: $($(PKG)_TARGET_BINARY)


$(pkg)-clean:
	-$(SUBMAKE) -C $(7ZIP_COMPILE_DIR) -f makefile.gcc PROG=$(7ZIP_BINARY_FILE) clean

$(pkg)-uninstall:
	$(RM) $(7ZIP_TARGET_BINARY)

$(PKG_FINISH)
