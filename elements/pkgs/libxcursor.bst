kind: autotools

sources:
  - kind: git_repo
    url: fdo-git:xorg/lib/libxcursor
    track: libXcursor-*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/util-macros.bst
  - pkgs/libtool.bst
  - pkgs/pkgconf.bst
  - pkgs/libx11.bst
  - pkgs/libxrender.bst
  - pkgs/libxfixes.bst
