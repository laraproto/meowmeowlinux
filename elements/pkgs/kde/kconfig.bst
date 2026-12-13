kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/kconfig
    track: v6*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst
  - pkgs/qt/declarative.bst
  - pkgs/qt/tools.bst

depends:
  - pkgs/qt/base.bst
