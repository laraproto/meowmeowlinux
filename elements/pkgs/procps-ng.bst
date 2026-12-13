kind: autotools

sources:
  - kind: git_repo
    url: gitlab:procps-ng/procps
    track: v*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/pkgconf.bst
  - pkgs/gettext.bst
  - pkgs/libtool.bst
  - pkgs/automake.bst
  - pkgs/findutils.bst
  - pkgs/tar.bst
  - pkgs/gzip.bst
  - pkgs/diffutils.bst

depends:
  - groups/minimum.bst
  - pkgs/ncurses.bst
  - pkgs/systemd.bst

variables:
  conf-local: --disable-kill --with-systemd
