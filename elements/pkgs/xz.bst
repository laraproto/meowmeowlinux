kind: cmake

sources:
  - kind: git_repo
    url: github:tukaani-project/xz
    track: "v*.*.*"

build-depends:
  - groups/cmake.bst

variables:
  cmake-local: -D BUILD_SHARED_LIBS=ON -D BUILD_STATIC_LIBS=OFF
