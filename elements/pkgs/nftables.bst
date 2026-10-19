kind: autotools

sources:
  - kind: git_repo
    url: netfilter:nftables
    track: v*.*.*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/bison.bst
  - pkgs/flex.bst
  - pkgs/libtool.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/libnftnl.bst
  - pkgs/libedit.bst

variables:
  conf-local: --disable-man-doc
