kind: autotools

sources:
  - kind: git_repo
    url: codeberg:guile/guile
    track: v2.2.*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/flex.bst
  - pkgs/bison.bst
  - pkgs/gettext.bst
  - pkgs/pkgconf.bst
  - pkgs/tar.bst
  - pkgs/gzip.bst
  - pkgs/findutils.bst
  - pkgs/texinfo.bst

depends:
  - pkgs/libunistring.bst
  - pkgs/libffi.bst
  - pkgs/bdw-gc.bst
  - pkgs/libtool.bst

config:
  configure-commands:
    (<):
      - echo 2.2 > .tarball-version
