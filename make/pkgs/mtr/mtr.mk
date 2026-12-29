$(call PKG_INIT_BIN, $(if $(FREETZ_PACKAGE_MTR_VERSION_ABANDON),0.80,f392168771570b0fdc104c38dea6bbc2ce585710))
$(PKG)_SOURCE:=$(pkg)-$($(PKG)_VERSION).tar.gz
$(PKG)_HASH_ABANDON:=76bbdd97faf3b805933a50858549ddba895911d6891c6cc51db472567cff0ec0
$(PKG)_HASH_CURRENT:=e0998966818923710819162ce75e3434f1e3cf5e09ddb1722d89190172439489
$(PKG)_HASH:=$($(PKG)_HASH_$(if $(FREETZ_PACKAGE_MTR_VERSION_ABANDON),ABANDON,CURRENT))
$(PKG)_SITE_ABANDON:=https://www.bitwizard.nl/mtr/files
$(PKG)_SITE_CURRENT:=git@https://github.com/traviscross/mtr.git
$(PKG)_SITE:=$(MTR_SITE_$(if $(FREETZ_PACKAGE_MTR_VERSION_ABANDON),ABANDON,CURRENT))
### WEBSITE:=https://www.bitwizard.nl/mtr/
### MANPAGE:=https://linux.die.net/man/8/mtr
### CHANGES:=https://github.com/traviscross/mtr/blob/master/NEWS
### CVSREPO:=https://github.com/traviscross/mtr
### STEWARD:=fda77

$(PKG)_BINARY:=mtr $(if $(FREETZ_PACKAGE_MTR_VERSION_ABANDON),,mtr-packet)
$(PKG)_BINARY_BUILD_DIR:=$($(PKG)_BINARY:%=$($(PKG)_DIR)/%)
$(PKG)_BINARY_TARGET_DIR:=$($(PKG)_BINARY:%=$($(PKG)_DEST_DIR)/usr/sbin/%)

$(PKG)_DEPENDS_ON += lzma2-host
$(PKG)_DEPENDS_ON += ncurses

$(PKG)_REBUILD_SUBOPTS += FREETZ_TARGET_IPV6_SUPPORT

$(PKG)_CONDITIONAL_PATCHES+=$(if $(FREETZ_PACKAGE_MTR_VERSION_ABANDON),abandon,current)

# new versions have no release-tar but only a git tag
$(PKG)_CONFIGURE_PRE_CMDS += $(if $(FREETZ_PACKAGE_MTR_VERSION_ABANDON),,./bootstrap.sh;)

$(PKG)_CONFIGURE_ENV += ac_cv_lib_cap_cap_set_proc=no

$(PKG)_CONFIGURE_OPTIONS += --enable-shared
$(PKG)_CONFIGURE_OPTIONS += --disable-static
ifeq ($(strip $(FREETZ_PACKAGE_MTR_VERSION_ABANDON)),y)
$(PKG)_CONFIGURE_OPTIONS += --with-ncurses
#$(PKG)_CONFIGURE_OPTIONS += --with-ipinfo
#$(PKG)_CONFIGURE_OPTIONS += --without-libasan
$(PKG)_CONFIGURE_OPTIONS += --without-jansson
endif
$(PKG)_CONFIGURE_OPTIONS += --without-gtk
$(PKG)_CONFIGURE_OPTIONS += --disable-gtktest
$(PKG)_CONFIGURE_OPTIONS += $(if $(FREETZ_TARGET_IPV6_SUPPORT),,--disable-ipv6)


$(PKG_SOURCE_DOWNLOAD)
$(PKG_UNPACKED)
$(PKG_CONFIGURED_CONFIGURE)

$($(PKG)_BINARY_BUILD_DIR): $($(PKG)_DIR)/.configured
	$(SUBMAKE) -C $(MTR_DIR) $(SILENT)

$($(PKG)_BINARY_TARGET_DIR): $($(PKG)_DEST_DIR)/usr/sbin/%: $($(PKG)_DIR)/$($(PKG)_BUILD_SUBDIR)%
	$(INSTALL_BINARY_STRIP)

$(pkg):

$(pkg)-precompiled: $($(PKG)_BINARY_TARGET_DIR)


$(pkg)-clean:
	-$(SUBMAKE) -C $(MTR_DIR) clean

$(pkg)-uninstall:
	$(RM) $(MTR_BINARY_TARGET_DIR)

$(PKG_FINISH)

