kind: cmake

sources:
  - kind: git_repo
    url: kde:plasma/knighttime
    track: v6.*.*
    exclude:
      - "v6.*.9*"

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/positioning.bst
  - pkgs/kde/kconfig.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/kde/kdbusaddons.bst
  - pkgs/kde/kholidays.bst
  - pkgs/kde/ki18n.bst
