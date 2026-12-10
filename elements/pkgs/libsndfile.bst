kind: autotools

sources:
  - kind: git_repo
    url: github:libsndfile/libsndfile
    track: 1.*.*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/pkgconf.bst
  - pkgs/libtool.bst
  - pkgs/autogen.bst

depends:
  - pkgs/python.bst
  - pkgs/opus.bst
  - pkgs/libvorbis.bst
  - pkgs/alsa-lib.bst

config:
  configure-commands:
    (<):
      - sed -i '/typedef enum/,/bool ;/d' src/ALAC/alac_{en,de}coder.c
