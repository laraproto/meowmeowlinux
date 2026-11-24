kind: cmake

sources:
  - kind: git_repo
    url: github:protocolbuffers/protobuf
    track: v*

build-depends:
  - pkgs/cmake.bst
  - groups/autotools.bst

depends:
  - pkgs/abseil-cpp.bst

variables:
  cmake-global: >-
    -D BUILD_SHARED_LIBS=ON 
    -D BUILD_STATIC_LIBS=OFF
