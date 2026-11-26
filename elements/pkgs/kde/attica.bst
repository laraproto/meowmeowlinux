kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/attica
    track: v6.*.*
    exclude:
      - v6*-*

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst

depends:
  - pkgs/qt/base.bst
