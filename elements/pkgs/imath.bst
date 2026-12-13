kind: cmake

sources:
  - kind: git_repo
    url: github:AcademySoftwareFoundation/imath
    track: v*.*.*
    exclude:
      - "*rc"

build-depends:
  - pkgs/cmake.bst
