kind: autotools

sources:
  - kind: git_repo
    url: gitlab:psmisc/psmisc
    track: v*.*
    exclude:
      - "*rc*"
  - kind: patch
    path: patches/psmisc/ncurses-wide.patch

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/gettext.bst
  - pkgs/findutils.bst
  - pkgs/gzip.bst
  - pkgs/tar.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/ncurses.bst

environment:
  LIBS: -lncursesw
