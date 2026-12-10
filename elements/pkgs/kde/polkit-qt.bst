kind: cmake

sources:
  - kind: git_repo
    url: kde:libraries/polkit-qt-1
    track: v*

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/glib.bst
  - pkgs/polkit.bst

variables:
  cmake-local: -D QT_MAJOR_VERSION=6
