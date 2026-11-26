kind: cmake

sources:
  - kind: git_repo
    url: github:BLAKE3-team/BLAKE3
    track: 1.*

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst

variables:
  cmake-local: -S c
