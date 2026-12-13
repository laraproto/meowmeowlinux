kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/kdbusaddons
    track: v6*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/tools.bst
