kind: make

sources:
  - kind: git_repo
    url: github:snowballstem/snowball
    track: v*

build-depends:
  - groups/autotools.bst
