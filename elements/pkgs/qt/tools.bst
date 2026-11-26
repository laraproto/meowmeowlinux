kind: cmake

sources:
  - kind: git_repo
    url: qt:qt/qttools
    track: v6*
    exclude:
      - v*-*
  - kind: git_module
    url: qt:playground/qlitehtml.git
    path: src/assistant/qlitehtml

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/litehtml.bst

variables:
  cmake-local: >-
    -D QLITEHTML_USE_SYSTEM_LITEHTML=ON
    -D QT_INSTALL_XDG_DESKTOP_ENTRIES=ON
