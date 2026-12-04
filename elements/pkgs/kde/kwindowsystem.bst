kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/kwindowsystem
    track: v6*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst
  - pkgs/pkgconf.bst
  - pkgs/qt/tools.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
  - pkgs/wayland-protocols.bst
  - pkgs/kde/plasma-wayland-protocols.bst
