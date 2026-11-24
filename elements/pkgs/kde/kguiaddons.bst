kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/kguiaddons
    track: v6*

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst

depends:
  - pkgs/kde/qt.bst
  - pkgs/libxcb.bst
