kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/ki18n
    track: v6*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst
  - pkgs/qt/tools.bst
  - pkgs/qt/declarative.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/gettext.bst
