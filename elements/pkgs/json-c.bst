kind: cmake

sources:
  - kind: git_repo
    url: github:json-c/json-c
    track: json-c-*.*-*

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst

variables:
  cmake-local: >-
    -D BUILD_STATIC_LIBS=OFF
    -D ENABLE_THREADING=ON
