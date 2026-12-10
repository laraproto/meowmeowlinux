kind: cmake

sources:
  - kind: git_repo
    url: kde:plasma/kinfocenter
    track: v6.*.*
    exclude:
      - v*.9*

build-depends:
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
  - pkgs/qt/graphs.bst
  - pkgs/kde/kauth.bst
  - pkgs/kde/kconfig.bst
  - pkgs/kde/solid.bst
  - pkgs/kde/ki18n.bst
  - pkgs/kde/kcmutils.bst
  - pkgs/kde/kio.bst
  - pkgs/kde/kservice.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/dmidecode.bst
  - pkgs/wayland.bst
  - pkgs/kde/kpipewire.bst
  - pkgs/iproute2.bst
  - pkgs/mesa.bst
  - pkgs/fwupd.bst

variables:
  build-dir: .
  cmake-local: -D BUILD_DOC=OFF
