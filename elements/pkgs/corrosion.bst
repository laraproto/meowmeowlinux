kind: cmake

sources:
  - kind: git_repo
    url: github:corrosion-rs/corrosion
    track: v*
    exclude:
      - v*-*

build-depends:
  - groups/autotools.bst

depends:
  - pkgs/cmake.bst
  - pkgs/rust.bst
