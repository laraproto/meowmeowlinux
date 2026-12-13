kind: autotools

sources:
  - kind: git_repo
    url: fdo:xorg/lib/libice
    track: libICE-*.*.*

build-depends:
  - groups/autotools.bst
  - pkgs/libtool.bst
  - pkgs/pkgconf.bst
  - pkgs/automake.bst

depends:
  - pkgs/xtrans.bst
  - pkgs/xorgproto.bst
  - pkgs/util-macros.bst
