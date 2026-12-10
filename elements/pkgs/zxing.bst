kind: cmake

sources:
  - kind: git_repo
    url: github:zxing-cpp/zxing-cpp
    track: v*
    exclude:
      - v*-*
  - kind: git_module
    url: github:zint/zint
    path: zint

build-depends:
  - pkgs/cmake.bst
  - pkgs/pkgconf.bst
  - pkgs/stb.bst

depends:
  - groups/minimum.bst

variables:
  cmake-local: >-
    -D STB_IMAGE_INCLUDE_DIR=/usr/include/stb
