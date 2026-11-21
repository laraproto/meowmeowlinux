kind: cmake

sources:
  - kind: git_repo
    url: github:protocolbuffers/protobuf
    track: v*

build-depends:
  - pkgs/cmake.bst
  - groups/autotools.bst
  - pkgs/abseil-cpp.bst
