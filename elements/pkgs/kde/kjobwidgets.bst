kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/kjobwidgets
    track: v6*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst
  - pkgs/qt/tools.bst
  - groups/python.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/kde/kwidgetsaddons.bst
  - pkgs/kde/knotifications.bst
