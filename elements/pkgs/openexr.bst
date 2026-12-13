kind: cmake

sources:
  - kind: git_repo
    url: github:academysoftwarefoundation/openexr
    track: v*.*.*
    exclude:
      - "*rc"
      - "*rc*"

build-depends:
  - pkgs/cmake.bst
  - pkgs/pkgconf.bst

depends:
  - groups/minimum.bst
  - pkgs/imath.bst
