kind: cmake

sources:
  - kind: git_repo
    url: github:taglib/taglib
    track: v*.*.*
  - kind: git_module
    url: github:nemtrif/utfcpp
    path: 3rdparty/utfcpp

build-depends:
  - pkgs/cmake.bst

depends:
  - groups/minimum.bst
