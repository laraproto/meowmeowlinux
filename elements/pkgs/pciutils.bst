kind: autotools

sources:
  - kind: git_repo
    url: kernel:utils/pciutils/pciutils
    track: v*.*.*

build-depends:
  - groups/autotools.bst
