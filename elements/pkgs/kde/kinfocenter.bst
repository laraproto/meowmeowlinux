kind: cmake

sources:
  - kind: git_repo
    url: kde:plasma/kinfocenter
    track: v6.*.*
    exclude:
      - v*.9*

build-depends:
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
