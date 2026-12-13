kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/knewstuff
    track: v6*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/cmake.bst
  - pkgs/qt/tools.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
  - pkgs/kde/karchive.bst
  - pkgs/kde/kconfig.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/kde/ki18n.bst
  - pkgs/kde/kpackage.bst
  - pkgs/kde/kwidgetsaddons.bst
  - pkgs/kde/attica.bst
  - pkgs/kde/kirigami.bst
