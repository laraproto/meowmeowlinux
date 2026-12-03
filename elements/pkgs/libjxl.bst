kind: cmake

sources:
  - kind: git_repo
    url: github:libjxl/libjxl
    track: v*

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst

depends:
  - pkgs/brotli.bst
  - pkgs/libpng.bst
  - pkgs/libjpeg.bst
  - pkgs/highway.bst
  - pkgs/lcms.bst

variables:
  cmake-local: >-
    -D BUILD_TESTING=OFF
    -D JPEGXL_ENABLE_SKCMS=OFF
    -D JPEGXL_ENABLE_SJPEG=OFF
