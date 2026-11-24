kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/karchive
    track: v6*

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/kde/qt.bst
  - pkgs/xz.bst
