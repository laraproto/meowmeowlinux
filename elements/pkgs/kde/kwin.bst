kind: cmake

sources:
  - kind: git_repo
    url: kde:plasma/kwin
    track: v6.*.*
    exclude:
      - "v6.*.9*"

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/qt/tools.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/compat.bst
  - pkgs/qt/declarative.bst
  - pkgs/qt/svg.bst
  - pkgs/kde/kauth.bst
  - pkgs/kde/kcolorscheme.bst
  - pkgs/kde/kconfig.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/kde/kcrash.bst
  - pkgs/kde/kdbusaddons.bst
  - pkgs/kde/kglobalaccel.bst
  - pkgs/kde/kguiaddons.bst
  - pkgs/kde/ki18n.bst
  - pkgs/kde/kidletime.bst
  - pkgs/kde/kpackage.bst
  - pkgs/kde/kservice.bst
  - pkgs/kde/ksvg.bst
  - pkgs/kde/kwidgetsaddons.bst
  - pkgs/kde/kwindowsystem.bst
  - pkgs/kde/kdeclarative.bst
  - pkgs/kde/kcmutils.bst
  - pkgs/kde/knewstuff.bst
  - pkgs/kde/kxmlgui.bst
  - pkgs/kde/krunner.bst
  - pkgs/kde/kdecoration.bst
  - pkgs/kde/kglobalacceld.bst
  - pkgs/kde/plasma-activities.bst
  - pkgs/kde/kpipewire.bst
  - pkgs/kde/libplasma.bst
  - pkgs/kde/kwayland.bst
  - pkgs/kde/knighttime.bst
  - pkgs/kde/kscreenlocker.bst
  - pkgs/wayland-protocols.bst
  - pkgs/lcms.bst
  - pkgs/libcap.bst
  - pkgs/libxkbcommon.bst
  - pkgs/libxcvt.bst
  - pkgs/libevdev.bst
  - pkgs/libdisplay-info.bst
