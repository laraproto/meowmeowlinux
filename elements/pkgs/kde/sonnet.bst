kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/sonnet
    track: v6*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst
  - pkgs/qt/tools.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
  - pkgs/aspell.bst
