kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/kguiaddons
    track: v6*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst
  - groups/python.bst
  - pkgs/wayland-protocols.bst
  - pkgs/pkgconf.bst
  - pkgs/qt/declarative.bst
  - pkgs/python/shiboken.bst
  - pkgs/python/pyside6.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/libxcb.bst
  - pkgs/kde/plasma-wayland-protocols.bst
