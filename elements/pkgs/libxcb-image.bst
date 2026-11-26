kind: autotools

sources:
  - kind: git_repo
    url: fdo-git:xorg/lib/libxcb-image
    track: xcb-util-image-*
  - kind: git_module
    url: fdo-git:xorg/util/xcb-util-m4
    path: m4

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/pkgconf.bst
  - pkgs/libtool.bst
  - pkgs/findutils.bst
  - pkgs/util-macros.bst
  - pkgs/libx11.bst
  - pkgs/xcb-util.bst
