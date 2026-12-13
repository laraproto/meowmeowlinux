kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/kidletime
    track: v6.*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/kde/plasma-wayland-protocols.bst
  - pkgs/wayland-protocols.bst
  - pkgs/wayland.bst
