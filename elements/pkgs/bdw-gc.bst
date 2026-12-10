kind: cmake

sources:
  - kind: git_repo
    url: github:bdwgc/bdwgc
    track: v*.*.*

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
