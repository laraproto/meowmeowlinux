kind: autotools

sources:
  - kind: tar
    url: 0pointer:libcanberra/libcanberra-0.30.tar.xz

build-depends:
  - groups/autotools.bst
  - pkgs/pkgconf.bst

depends:
  - groups/minimum.bst
  - pkgs/libtool.bst
  - pkgs/libvorbis.bst
