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
  - pkgs/kde/qt.bst
  - pkgs/icu-new.bst

variables:
  cmake-local: -D BUILD_TESTING=OFF
