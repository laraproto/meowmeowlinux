kind: cmake

sources:
  - kind: git_repo
    url: github:libarchive/libarchive
    track: v*.*.*

build-depends:
  - pkgs/cmake.bst
  - groups/autotools.bst
