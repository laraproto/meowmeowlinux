kind: manual

sources:
  - kind: git_repo
    url: kernel:libs/libcap/libcap.git
    track: v*

build-depends:
  - groups/autotools.bst
  - pkgs/attr.bst
  - pkgs/linux-pam.bst
  - pkgs/findutils.bst
  - pkgs/diffutils.bst

config:
  configure-commands:
    - |
      sed -i 's:LIBDIR:PAM_&:g' pam_cap/Makefile
      sed -i '/install.*STALIBNAME/ s/^/#/' libcap/Makefile
  build-commands:
    - |
      make
  install-commands:
    - |
      make DESTDIR=%{install-root} prefix=%{prefix} \
        SBINDIR=%{bindir} \
        PAM_LIBDIR=%{libdir} \
        lib=lib \
        RAISE_SETFCAP=no install
