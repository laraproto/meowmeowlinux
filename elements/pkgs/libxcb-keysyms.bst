kind: autotools

sources:
  - kind: git_repo
    url: fdo-git:xorg/lib/libxcb-keysyms
    track: xcb-util-keysyms-*
  - kind: git_module
    url: fdo-git:xorg/util/xcb-util-m4
    path: m4

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/util-macros.bst
  - pkgs/libtool.bst
  - pkgs/pkgconf.bst
  - pkgs/libxcb.bst
