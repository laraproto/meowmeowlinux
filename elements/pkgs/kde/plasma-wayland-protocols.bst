kind: cmake

sources:
  - kind: git_repo
    url: kde:libraries/plasma-wayland-protocols
    track: v*

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst

depends:
  - pkgs/wayland-protocols.bst
  - pkgs/qt/base.bst
