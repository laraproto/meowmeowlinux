kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/ksvg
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
  - pkgs/qt/svg.bst
  - pkgs/kde/karchive.bst
  - pkgs/kde/kconfig.bst
  - pkgs/kde/kcolorscheme.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/kde/kguiaddons.bst
  - pkgs/kde/kirigami.bst
