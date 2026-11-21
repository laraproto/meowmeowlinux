kind: cmake

sources:
  - kind: git_repo
    url: github:abseil/abseil-cpp
    track: 202*.*

build-depends:
  - pkgs/cmake.bst
  - groups/autotools.bst
