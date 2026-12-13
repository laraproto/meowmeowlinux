kind: cmake

sources:
  - kind: git_repo
    url: kde:system/kio-fuse
    track: v*

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/kde/kio.bst

variables:
  cmake-local: -D QT6=ON
