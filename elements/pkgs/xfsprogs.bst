kind: autotools

sources:
  - kind: git_repo
    url: kernel:fs/xfs/xfsprogs-dev.git
    track: v*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/libtool.bst
  - pkgs/gettext.bst
  - pkgs/tar.bst
  - pkgs/gzip.bst
  - pkgs/pkgconf.bst
  - pkgs/findutils.bst
  - pkgs/diffutils.bst

depends:
  - pkgs/libinih.bst
  - pkgs/liburcu.bst
  - pkgs/icu.bst
  - pkgs/util-linux.bst
  - pkgs/systemd.bst

variables:
  build-dir: .
  # xfsprogs ships a custom install-sh; make configure copies it to the top level.
  autogen: make configure
  make-args: DIST_ROOT=%{install-root} PKG_SBIN_DIR=%{install-root}/usr/bin PKG_INC_DIR=%{install-root}/usr/include PKG_LIB_DIR=%{install-root}/usr/lib
