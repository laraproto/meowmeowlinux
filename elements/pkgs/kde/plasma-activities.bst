kind: cmake

sources:
  - kind: git_repo
    url: kde:plasma/plasma-activities
    track: v6.*

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
  - pkgs/kde/kconfig.bst
  - pkgs/kde/kcoreaddons.bst
