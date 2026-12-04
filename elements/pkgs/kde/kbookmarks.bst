kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/kbookmarks
    track: v6*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst
  - pkgs/qt/tools.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
  - pkgs/kde/kconfig.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/kde/kwidgetsaddons.bst
