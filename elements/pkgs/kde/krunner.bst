kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/krunner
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
  - pkgs/kde/kconfig.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/kde/ki18n.bst
  - pkgs/kde/kwindowsystem.bst
  - pkgs/kde/kitemmodels.bst
