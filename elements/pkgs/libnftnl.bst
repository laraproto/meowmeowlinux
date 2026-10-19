kind: autotools

sources:
  - kind: git_repo
    url: netfilter:libnftnl
    track: libnftnl-*.*.*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/libtool.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/libnml.bst
