kind: autotools

sources:
  - kind: git_repo
    url: netfilter:libmnl
    track: libmnl-*.*.*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/libtool.bst
