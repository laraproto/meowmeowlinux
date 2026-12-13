kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/baloo
    track: v6.*.*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/qt/declarative.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/kde/kconfig.bst
  - pkgs/kde/kdbusaddons.bst
  - pkgs/kde/ki18n.bst
  - pkgs/kde/kidletime.bst
  - pkgs/kde/solid.bst
  - pkgs/kde/kfilemetadata.bst
  - pkgs/kde/kcrash.bst
  - pkgs/kde/kio.bst
  - pkgs/lmdb.bst
