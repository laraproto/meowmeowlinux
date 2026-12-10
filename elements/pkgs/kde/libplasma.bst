kind: cmake

sources:
  - kind: git_repo
    url: kde:plasma/libplasma
    track: v6.*
    exclude:
      - v6.*.9*

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
  - pkgs/qt/svg.bst
  - pkgs/kde/kconfig.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/kde/kglobalaccel.bst
  - pkgs/kde/kguiaddons.bst
  - pkgs/kde/ki18n.bst
  - pkgs/kde/kiconthemes.bst
  - pkgs/kde/kio.bst
  - pkgs/kde/kwindowsystem.bst
  - pkgs/kde/knotifications.bst
  - pkgs/kde/kpackage.bst
  - pkgs/kde/kirigami.bst
  - pkgs/kde/ksvg.bst
  - pkgs/kde/kcolorscheme.bst
  - pkgs/kde/plasma-activities.bst
  - pkgs/wayland-protocols.bst
  - pkgs/gzip.bst
