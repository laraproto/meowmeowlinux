kind: cmake

sources:
  - kind: git_repo
    url: kde:plasma/union
    track: v6.*

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/kde/kguiaddons.bst
  - pkgs/kde/kconfig.bst
  - pkgs/kde/kiconthemes.bst
  - pkgs/kde/kcolorscheme.bst
  - pkgs/kde/cxx-rust-cssparser.bst
