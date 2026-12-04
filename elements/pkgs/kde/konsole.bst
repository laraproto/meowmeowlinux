kind: cmake

sources:
  - kind: git_repo
    url: kde:utilities/konsole
    track: v*.*.*
    exclude:
      - v*.90
      - v*.80

build-depends:
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/pkgconf.bst
  - pkgs/findutils.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/multimedia.bst
  - pkgs/kde/knewstuff.bst
  - pkgs/kde/kcrash.bst
  - pkgs/kde/kconfig.bst
  - pkgs/kde/kbookmarks.bst
  - pkgs/kde/kconfigwidgets.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/kde/ki18n.bst
  - pkgs/kde/kio.bst
  - pkgs/kde/knotifications.bst
  - pkgs/kde/kparts.bst
  - pkgs/kde/kservice.bst
  - pkgs/kde/ktextwidgets.bst
  - pkgs/kde/knotifyconfig.bst
  - pkgs/kde/kwidgetsaddons.bst
  - pkgs/kde/kxmlgui.bst
  - pkgs/kde/kpty.bst
  - pkgs/libssh.bst
  - pkgs/dbus.bst

variables:
  cmake-local: -D BUILD_TESTING=OFF
