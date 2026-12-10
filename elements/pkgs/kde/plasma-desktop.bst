kind: cmake

sources:
  - kind: git_repo
    url: kde:plasma/plasma-desktop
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
  - pkgs/qt/compat.bst
  - pkgs/kde/kxmlgui.bst
  - pkgs/kde/kconfig.bst
  - pkgs/kde/knotifications.bst
  - pkgs/kde/krunner.bst
  - pkgs/kde/knotifyconfig.bst
  - pkgs/kde/kauth.bst
  - pkgs/kde/kcrash.bst
  - pkgs/kde/ki18n.bst
  - pkgs/kde/kiconthemes.bst
  - pkgs/kde/kcmutils.bst
  - pkgs/kde/sonnet.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/kde/kguiaddons.bst
  - pkgs/kde/kdbusaddons.bst
  - pkgs/kde/kwidgetsaddons.bst
  - pkgs/kde/kcodecs.bst
  - pkgs/kde/kglobalaccel.bst
  - pkgs/kde/ksvg.bst
  - pkgs/kde/kpackage.bst
  - pkgs/kde/knewstuff.bst
  - pkgs/kde/attica.bst
  - pkgs/kde/plasma5support.bst
  - pkgs/kde/libplasma.bst
  - pkgs/kde/plasma-workspace.bst
  - pkgs/kde/plasma-activities-stats.bst
  - pkgs/kde/polkit-qt.bst
