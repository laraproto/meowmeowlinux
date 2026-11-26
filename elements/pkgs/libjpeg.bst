kind: cmake

sources:
  - kind: git_repo
    url: github:libjpeg-turbo/libjpeg-turbo
    track: 3.*

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst

depends:
  - groups/minimum.bst

variables:
  cmake-local: >-
    -D WITH_JPEG8=ON
    -D ENABLE_STATIC=FALSE
