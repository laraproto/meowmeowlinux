kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/kfilemetadata
    track: v6.*.*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/kde/ki18n.bst
  - pkgs/kde/karchive.bst
  - pkgs/kde/kconfig.bst
  - pkgs/ffmpeg.bst
  - pkgs/kde/kcoreaddons.bst
  - pkgs/kde/kcodecs.bst
