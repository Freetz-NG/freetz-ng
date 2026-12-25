$(call PKG_INIT_BIN, 0.8.4)
$(PKG)_SOURCE:=$(pkg)-$($(PKG)_VERSION).tar.gz
$(PKG)_HASH:=ad5b9bf24713aed02906507a503ed0c85e26921c9bea63c72adac4a5ee39e416
$(PKG)_SITE:=@SF/$(pkg)
### WEBSITE:=https://siproxd.sourceforge.io/
### MANPAGE:=https://siproxd.sourceforge.io/?op=odoc
### CHANGES:=https://siproxd.sourceforge.io/?op=changelog
### CVSREPO:=https://github.com/hb9xar/siproxd

$(PKG)_BINARY_BUILD_DIR := $($(PKG)_DIR)/src/$(pkg)
$(PKG)_BINARY_TARGET_DIR := $($(PKG)_DEST_DIR)/usr/bin/$(pkg)

$(PKG)_MODULES_DIR := $(FREETZ_LIBRARY_DIR)/$(pkg)
$(PKG)_MODULES_ALL := defaulttarget fix_bogus_via logcall prefix regex shortdial stun demo
$(PKG)_MODULES := $(call PKG_SELECTED_SUBOPTIONS,$($(PKG)_MODULES_ALL),PLUGIN)

$(PKG)_MODULES_SO_BUILD_DIR := $($(PKG)_MODULES:%=$($(PKG)_DIR)/src/.libs/plugin_%.so)
$(PKG)_MODULES_SO_TARGET_DIR := $($(PKG)_MODULES:%=$($(PKG)_DEST_DIR)$($(PKG)_MODULES_DIR)/plugin_%.so)
$(PKG)_MODULES_LA_BUILD_DIR := $($(PKG)_MODULES:%=$($(PKG)_DIR)/src/plugin_%.la)
$(PKG)_MODULES_LA_TARGET_DIR := $($(PKG)_MODULES:%=$($(PKG)_DEST_DIR)$($(PKG)_MODULES_DIR)/plugin_%.la)

$(PKG)_EXCLUDED += $(patsubst %,$($(PKG)_DEST_DIR)$($(PKG)_MODULES_DIR)/plugin_%.so,$(filter-out $($(PKG)_MODULES),$($(PKG)_MODULES_ALL)))
$(PKG)_EXCLUDED += $(patsubst %,$($(PKG)_DEST_DIR)$($(PKG)_MODULES_DIR)/plugin_%.la,$(filter-out $($(PKG)_MODULES),$($(PKG)_MODULES_ALL)))

$(PKG)_DEPENDS_ON += libosip2 libtool
$(PKG)_DEPENDS_ON += config-host

$(PKG)_CONFIGURE_PRE_CMDS += $(call PKG_UPDATE_CONFIGS,./scripts/)
$(PKG)_CONFIGURE_PRE_CMDS += $(call PKG_PREVENT_RPATH_HARDCODING,./configure)

# plugin_blacklist  needs sqlite, dont use it
$(PKG)_CONFIGURE_PRE_CMDS += $(SED) -i -e 's|plugin_blacklist\.la||g' src/Makefile.in;

$(PKG)_CONFIGURE_OPTIONS += --without-included-ltdl
$(PKG)_CONFIGURE_OPTIONS += --with-ltdl-include="$(TARGET_TOOLCHAIN_STAGING_DIR)/usr/include"
$(PKG)_CONFIGURE_OPTIONS += --with-ltdl-lib="$(TARGET_TOOLCHAIN_STAGING_DIR)/usr/lib"
$(PKG)_CONFIGURE_OPTIONS += --with-libosip-prefix="$(TARGET_TOOLCHAIN_STAGING_DIR)/usr"
$(PKG)_CONFIGURE_OPTIONS += --enable-shared
$(PKG)_CONFIGURE_OPTIONS += --disable-debug
$(PKG)_CONFIGURE_OPTIONS += --disable-doc

$(PKG)_CONFIGURE_ENV += ac_cv_lib_resolv_res_query=no
$(PKG)_CONFIGURE_ENV += ac_cv_lib_resolv___res_query=no
$(PKG)_CONFIGURE_ENV += ac_cv_header_resolv_h=no

$(PKG)_CFLAGS := $(TARGET_CFLAGS)
$(PKG)_CFLAGS += -pthread
$(PKG)_CFLAGS += -fcommon
$(PKG)_CFLAGS += -fno-strict-aliasing -ffunction-sections -fdata-sections


$(PKG_SOURCE_DOWNLOAD)
$(PKG_UNPACKED)
$(PKG_CONFIGURED_CONFIGURE)

$($(PKG)_BINARY_BUILD_DIR): $($(PKG)_DIR)/.configured
	$(SUBMAKE) -C $(SIPROXD_DIR) \
		CFLAGS="$(SIPROXD_CFLAGS)" \
		all

$($(PKG)_BINARY_TARGET_DIR): $($(PKG)_BINARY_BUILD_DIR)
	$(INSTALL_BINARY_STRIP)

$($(PKG)_MODULES_SO_TARGET_DIR): $($(PKG)_DEST_DIR)$($(PKG)_MODULES_DIR)/%: $($(PKG)_DIR)/src/.libs/%
	$(INSTALL_BINARY_STRIP)

$($(PKG)_MODULES_LA_TARGET_DIR): $($(PKG)_DEST_DIR)$($(PKG)_MODULES_DIR)/%: $($(PKG)_DIR)/src/%
	$(INSTALL_FILE)
	sed -i -r \
		-e 's,$(TARGET_TOOLCHAIN_STAGING_DIR),,g' \
		-e 's,/usr/lib/siproxd,$(SIPROXD_MODULES_DIR),g' \
		-e 's,/usr/lib/lib([^.]+)[.]la,-l\1,g;s,-L/usr/lib/?,,g' \
		-e 's,(installed=)no,\1yes,g' \
		$@

$(pkg):

$(pkg)-precompiled: $($(PKG)_BINARY_TARGET_DIR)  $($(PKG)_MODULES_SO_TARGET_DIR) $($(PKG)_MODULES_LA_TARGET_DIR)


$(pkg)-clean:
	-$(SUBMAKE) -C $(SIPROXD_DIR) clean
	$(RM) $(SIPROXD_DIR)/.configured

$(pkg)-uninstall:
	$(RM) -r $(SIPROXD_BINARY_TARGET_DIR) $(SIPROXD_DEST_DIR)$(SIPROXD_MODULES_DIR)

$(PKG_FINISH)
