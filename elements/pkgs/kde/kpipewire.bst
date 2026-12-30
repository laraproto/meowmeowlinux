kind: cmake

sources:
  - kind: git_repo
    url: kde:plasma/kpipewire
    track: v6.*

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
  - pkgs/kde/ki18n.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/kde/plasma-wayland-protocols.bst
  - pkgs/pipewire.bst
  - pkgs/libepoxy.bst
