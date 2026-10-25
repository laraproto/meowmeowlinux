kind: cmake

sources:
  - kind: git_repo
    url: github:libcheck/check
    track: "*.*.*"

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst

depends:
  - pkgs/gawk.bst
