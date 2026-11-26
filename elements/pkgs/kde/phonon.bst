kind: cmake

sources:
  - kind: git_repo
    url: kde:libraries/phonon
    track: v*.*.*

build-depends:
  - pkgs/cmake.bst
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/qt/base.bst
  - pkgs/qt/compat.bst
  - pkgs/qt/declarative.bst
  - pkgs/qt/tools.bst

variables:
  cmake-local: -D PHONON_BUILD_QT5=OFF
