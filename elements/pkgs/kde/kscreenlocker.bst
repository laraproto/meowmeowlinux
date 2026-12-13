kind: cmake

sources:
  - kind: git_repo
    url: kde:plasma/kscreenlocker
    track: v6.*.*
    exclude:
      - "v6.*.9*"

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
  - pkgs/kde/kcrash.bst
  - pkgs/kde/kcmutils.bst
  - pkgs/kde/kio.bst
  - pkgs/kde/kglobalaccel.bst
  - pkgs/kde/ki18n.bst
  - pkgs/kde/kidletime.bst
  - pkgs/kde/knotifications.bst
  - pkgs/kde/solid.bst
  - pkgs/kde/kwindowsystem.bst
  - pkgs/kde/kxmlgui.bst
  - pkgs/kde/ksvg.bst
  - pkgs/kde/libplasma.bst
  - pkgs/kde/layer-shell-qt.bst
  - pkgs/kde/kscreen.bst

variables:
  cmake-local: -D BUILD_TESTING=OFF
