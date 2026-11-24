kind: cmake

sources:
  - kind: git_repo
    url: github:abseil/abseil-cpp
    track: 202*.*

build-depends:
  - pkgs/cmake.bst
  - groups/autotools.bst

variables:
  cmake-global: >-
    -D BUILD_SHARED_LIBS=ON 
    -D BUILD_STATIC_LIBS=OFF
