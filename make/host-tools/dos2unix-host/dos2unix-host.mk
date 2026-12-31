$(call TOOLS_INIT, 7.5.8)
$(PKG)_SOURCE:=dos2unix-$($(PKG)_VERSION).tar.gz
$(PKG)_HASH:=2f45beb650f3e84c3b8ae7f284d250c270166d0e1bba5a023e1cc64e1f6c4232
$(PKG)_SITE:=@SF/dos2unix
### WEBSITE:=https://dos2unix.sourceforge.io/
### MANPAGE:=https://waterlan.home.xs4all.nl/dos2unix/man1/dos2unix.htm
### CHANGES:=https://dos2unix.sourceforge.io/dos2unix/NEWS.txt
### CVSREPO:=https://sourceforge.net/p/dos2unix/dos2unix/ci/master/tree/
### STEWARD:=fda77

$(PKG)_BINARY:=$($(PKG)_DIR)/dos2unix
$(PKG)_TARGET_BINARY:=$(TOOLS_DIR)/dos2unix


$(TOOLS_SOURCE_DOWNLOAD)
$(TOOLS_UNPACKED)
$(TOOLS_CONFIGURED_NOP)

$($(PKG)_BINARY): $($(PKG)_DIR)/.configured
	$(TOOLS_SUBMAKE) -C $(DOS2UNIX_HOST_DIR)

$($(PKG)_TARGET_BINARY): $($(PKG)_BINARY)
	$(INSTALL_FILE)

$(pkg)-precompiled: $($(PKG)_TARGET_BINARY)


$(pkg)-clean:
	-$(MAKE) -C $(DOS2UNIX_HOST_DIR) clean

$(pkg)-dirclean:
	$(RM) -r $(DOS2UNIX_HOST_DIR)

$(pkg)-distclean: $(pkg)-dirclean
	$(RM) $(DOS2UNIX_HOST_TARGET_BINARY)

$(TOOLS_FINISH)
