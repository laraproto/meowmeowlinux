kind: meson

sources:
  - kind: git_repo
    url: github:benhoyt/inih
    track: r*

build-depends:
  - pkgs/meson.bst
  - pkgs/gcc.bst

depends:
  - groups/minimum.bst
