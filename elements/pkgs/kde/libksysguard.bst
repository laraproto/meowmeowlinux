kind: cmake

sources:
  - kind: git_repo
    url: kde:plasma/libksysguard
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
  - pkgs/qt/declarative.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/kde/kconfig.bst
  - pkgs/kde/ki18n.bst
  - pkgs/kde/kauth.bst
  - pkgs/kde/kservice.bst
  - pkgs/kde/kpackage.bst
  - pkgs/kde/knewstuff.bst
  - pkgs/kde/solid.bst
  - pkgs/libnl.bst
  - pkgs/lm-sensors.bst
