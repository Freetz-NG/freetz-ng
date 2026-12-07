$(call PKG_INIT_BIN, 1.0)

$(PKG)_CATEGORY_PKGS:=Web interfaces
$(PKG)_STARTLEVEL=30

$(PKG)_EXCLUDED += $(if $(FREETZ_PACKAGE_OPENSSH_VERSION_ABANDON),,etc/default.authorized-keys/id_dsa.def)
$(PKG)_EXCLUDED += $(if $(FREETZ_PACKAGE_OPENSSH_INTERNAL_CRYPTO),etc/default.authorized-keys/id_dsa.def)
$(PKG)_EXCLUDED += $(if $(FREETZ_PACKAGE_OPENSSH_VERSION_ABANDON),etc/default.authorized-keys/id_mldsa44_ed25519.def)


$(PKG_UNPACKED)

$(pkg):

$(pkg)-precompiled:


$(pkg)-clean:

$(PKG_FINISH)
