kind: cmake

sources:
  - kind: git_repo
    url: kde:frameworks/breeze-icons
    track: v6.*.*
    exclude:
      - v6*-*

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
  - pkgs/kde/extra-cmake-modules.bst
  - pkgs/libxml2.bst
  - pkgs/lxml.bst

depends:
  - pkgs/qt/base.bst
  - pkgs/icu.bst

variables:
  cmake-local: -D BUILD_TESTING=OFF
