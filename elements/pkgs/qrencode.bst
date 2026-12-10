kind: autotools

sources:
  - kind: git_repo
    url: github:fukuchi/libqrencode
    track: v4.*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/libtool.bst
  - pkgs/pkgconf.bst

config:
  configure-commands:
    (<):
      - rm autogen.sh
