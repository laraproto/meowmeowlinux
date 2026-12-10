kind: cmake

sources:
  - kind: git_repo
    url: kde:libraries/qca
    track: v*.*.*

build-depends:
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/compat.bst

variables:
  cmake-local: -D QT6=ON
