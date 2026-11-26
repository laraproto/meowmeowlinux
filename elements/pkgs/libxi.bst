kind: autotools

sources:
  - kind: git_repo
    url: fdo-git:xorg/lib/libxi
    track: libXi-*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/util-macros.bst
  - pkgs/pkgconf.bst
  - pkgs/libtool.bst
  - pkgs/libxext.bst
  - pkgs/xorgproto.bst
  - pkgs/libx11.bst

depends:
  - pkgs/libxfixes.bst
