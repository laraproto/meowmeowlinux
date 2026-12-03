kind: cmake

sources:
  - kind: git_repo
    url: github:strukturag/libheif
    track: v*

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst

depends:
  - pkgs/libjpeg.bst

variables:
  cmake-local: >-
    -D WITH_GDK_PIXBUF=OFF
    -D WITH_JPEG_ENCODER=ON
