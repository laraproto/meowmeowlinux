kind: autotools

sources:
  - kind: git_repo
    url: github:strace/strace
    track: v*

build-depends:
  - groups/autotools.bst
  - pkgs/findutils.bst
  - pkgs/automake.bst

variables:
  conf-local: --enable-mpers=no
