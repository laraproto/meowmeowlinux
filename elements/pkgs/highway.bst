kind: cmake

sources:
  - kind: git_repo
    url: github:google/highway
    track: 1.*

build-depends:
  - pkgs/cmake.bst
  - groups/autotools.bst

variables:
  cmake-local: -D BUILD_TESTING=OFF
