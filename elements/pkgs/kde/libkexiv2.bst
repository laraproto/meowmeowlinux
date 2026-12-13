kind: cmake

sources:
  - kind: git_repo
    url: kde:graphics/libkexiv2
    track: v*.*.*

build-depends:
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/exiv2.bst
