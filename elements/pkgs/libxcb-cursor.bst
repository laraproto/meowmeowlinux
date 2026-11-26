kind: autotools

sources:
  - kind: git_repo
    url: fdo-git:xorg/lib/libxcb-cursor
    track: xcb-util-cursor-*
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
  - pkgs/gperf.bst

depends:
  - pkgs/libxcb-render-util.bst
  - pkgs/libxcb-image.bst
