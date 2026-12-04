kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/kconfigwidgets
    track: v6*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/kde/kcodecs.bst
  - pkgs/kde/kconfig.bst
  - pkgs/kde/kguiaddons.bst
  - pkgs/kde/ki18n.bst
  - pkgs/kde/kwidgetsaddons.bst
  - pkgs/kde/kcolorscheme.bst
