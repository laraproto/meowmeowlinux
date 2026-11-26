kind: cmake

sources:
  - kind: git_repo
    url: github:litehtml/litehtml
    track: v*

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst

depends:
  - groups/minimum.bst
