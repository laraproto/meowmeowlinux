kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/kwallet
    track: v6*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
  - pkgs/kde/kconfig.bst
  - pkgs/kde/kwindowsystem.bst
  - pkgs/python/pyside6.bst
  - pkgs/kde/ki18n.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/kde/knotifications.bst
  - pkgs/kde/kwidgetsaddons.bst
  - pkgs/libgcrypt.bst
  - pkgs/kde/kcolorscheme.bst
  - pkgs/kde/kdbusaddons.bst
  - pkgs/kde/kcrash.bst
  - pkgs/kde/qca.bst
  - pkgs/libsecret.bst
