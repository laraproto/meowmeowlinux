kind: autotools

sources:
  - kind: git_repo
    url: fdo:xorg/lib/libxcb-keysyms
    track: xcb-util-keysyms-*
  - kind: git_module
    url: fdo:xorg/util/xcb-util-m4
    path: m4

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/util-macros.bst
  - pkgs/libtool.bst
  - pkgs/pkgconf.bst
  - pkgs/libxcb.bst
