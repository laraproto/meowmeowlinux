kind: meson

sources:
  - kind: git_repo
    url: github:util-linux/util-linux
    track: v*.*.*
    exclude:
      - "*-*"

build-depends:
  - groups/autotools.bst
  - pkgs/gettext.bst
  - pkgs/automake.bst
  - pkgs/bison.bst
  - pkgs/libtool.bst
  - pkgs/flex.bst
  - pkgs/tar.bst
  - pkgs/gzip.bst
  - pkgs/findutils.bst
  - pkgs/meson.bst
  - pkgs/python/sphinx.bst
  - pkgs/bash-completion.bst
  - pkgs/pkgconf.bst
  - pkgs/asciidoctor.bst
  - pkgs/systemd-stage1.bst

depends:
  - pkgs/libxcrypt.bst
  - pkgs/ncurses.bst
  - pkgs/libcap-ng.bst
  - pkgs/linux-pam.bst

variables:
  # Permissions appear broken inside of a buildstream sandbox
  meson-local: -D build-wall=disabled -D build-su=enabled
