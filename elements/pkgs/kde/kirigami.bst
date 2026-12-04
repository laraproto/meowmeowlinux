kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/kirigami
    track: v6*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
  - pkgs/qt/tools.bst
  - pkgs/qt/svg.bst
