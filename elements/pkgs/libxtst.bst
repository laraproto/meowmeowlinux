kind: autotools

sources:
  - kind: git_repo
    url: fdo-git:xorg/lib/libxtst
    track: libXtst-*

build-depends:
  - groups/autotools.bst
  - pkgs/libtool.bst
  - pkgs/automake.bst
  - pkgs/pkgconf.bst
  - pkgs/libxext.bst

depends:
  - pkgs/libx11.bst
  - pkgs/libxi.bst
