kind: autotools

sources:
  - kind: git_repo
    url: fdo:xdg/xdg-utils
    track: v*.*.*
    exclude:
      - "*-*"

build-depends:
  - groups/autotools.bst
