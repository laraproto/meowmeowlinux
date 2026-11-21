kind: autotools

sources:
  - kind: git_repo
    url: github:sqlite/sqlite
    track: version-*

build-depends:
  - groups/autotools.bst
