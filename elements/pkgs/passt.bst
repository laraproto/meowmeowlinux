kind: make

sources:
  - kind: git_repo
    url: passt:passt
    track: 20*_*_*.*

build-depends:
  - groups/autotools.bst
