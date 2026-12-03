kind: meson

sources:
  - kind: git_repo
    url: gnome:GNOME/tinysparql
    track: 3.*.*
    exclude:
      - 3.*.rc
      - 3.*.beta
      - 3.*.alpha
  - kind: tar
    url: snowball:libstemmer_c-3.0.1.tar.gz
    directory: subprojects/libstemmer_c-3.0.1

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/pkgconf.bst
  - pkgs/asciidoctor.bst
  - pkgs/bash-completion.bst
  - pkgs/vala.bst
  - pkgs/gi-docgen.bst

depends:
  - pkgs/glib.bst
  - pkgs/libpsl.bst
  - pkgs/json-glib.bst
  - pkgs/libsoup.bst
  - pkgs/pygobject.bst

variables:
  meson-local: -D tests=false -D man=false -D docs=false

config:
  configure-commands:
    (<):
      - cp -av subprojects/packagefiles/libstemmer/meson.build subprojects/libstemmer_c-3.0.1/meson.build
