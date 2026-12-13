kind: cmake

sources:
  - kind: git_repo
    url: kde:libraries/kirigami-addons
    track: v*.*.*

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst

depends:
  - pkgs/kde/kirigami.bst
  - pkgs/kde/ki18n.bst
  - pkgs/kde/kconfig.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/kde/kguiaddons.bst
  - pkgs/kde/kcolorscheme.bst
  - pkgs/kde/kcrash.bst
  - pkgs/kde/kiconthemes.bst
  - pkgs/kde/kcmutils.bst
