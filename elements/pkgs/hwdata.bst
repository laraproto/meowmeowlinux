kind: autotools

sources:
  - kind: git_repo
    url: github:vcrhonek/hwdata
    track: v*

build-depends:
  - groups/autotools.bst

variables:
  build-dir: .
