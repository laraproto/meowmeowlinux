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
  - pkgs/diffutils.bst

depends:
  - pkgs/libnftnl.bst
  - pkgs/readline.bst
  - pkgs/jansson.bst

variables:
  conf-local: >-
    --disable-man-doc
    --with-cli=readline
    --with-json
    --disable-debug
