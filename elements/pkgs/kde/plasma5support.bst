kind: cmake

sources:
  - kind: git_repo
    url: kde:plasma/plasma5support
    track: v6.*
    exclude:
      - v6.*.9*

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
  - pkgs/kde/kconfig.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/kde/kguiaddons.bst
  - pkgs/kde/ki18n.bst
  - pkgs/kde/knotifications.bst
  - pkgs/kde/solid.bst
  - pkgs/kde/kservice.bst
  - pkgs/kde/kidletime.bst
  - pkgs/kde/kunitconversion.bst
  - pkgs/kde/kholidays.bst
  - pkgs/kde/kio.bst
