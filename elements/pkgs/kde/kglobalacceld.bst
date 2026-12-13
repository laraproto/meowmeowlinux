kind: cmake

sources:
  - kind: git_repo
    url: kde:plasma/kglobalacceld
    track: v6.*.*
    exclude:
      - "v6.*.9*"

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/qt/tools.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
  - pkgs/kde/kconfig.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/kde/kglobalaccel.bst
  - pkgs/kde/kservice.bst
  - pkgs/kde/kio.bst
