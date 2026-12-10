kind: cmake

sources:
  - kind: git_repo
    url: kde:plasma/libkscreen
    track: v6*

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst
  - pkgs/qt/tools.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/kde/plasma-wayland-protocols.bst
