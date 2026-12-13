kind: autotools

sources:
  - kind: git_repo
    url: github:vasi/squashfuse
    track: v*.*.*

build-depends:
  - groups/autotools.bst

depends:
  - pkgs/libfuse2.bst
