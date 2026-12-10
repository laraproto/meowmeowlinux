kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/kholidays
    track: v6.*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/flex.bst
  - pkgs/bison.bst
  - pkgs/qt/tools.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
