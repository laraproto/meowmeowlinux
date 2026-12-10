kind: cmake

sources:
  - kind: git_repo
    url: kde:plasma/layer-shell-qt
    track: v6*

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
  - pkgs/wayland-protocols.bst
