kind: cmake

sources:
  - kind: git_repo
    url: kde:plasma/plasma-disks
    track: v*.*.*
    exclude:
      - v*.9*

build-depends:
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
  - pkgs/kde/ki18n.bst
  - pkgs/kde/kcmutils.bst
  - pkgs/kde/kio.bst
  - pkgs/kde/kdbusaddons.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/kde/knotifications.bst
  - pkgs/kde/ki18n.bst
  - pkgs/kde/kio.bst
  - pkgs/kde/solid.bst
  - pkgs/kde/kservice.bst
  - pkgs/kde/kauth.bst
