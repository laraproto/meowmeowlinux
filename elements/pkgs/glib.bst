kind: meson

(@):
  - elements/bootstrap/use.yml

sources:
  - kind: git_repo
    url: gnome:GNOME/glib
    track: "*.*.*"
  - kind: git_module
    path: subprojects/gvdb
    url: gnome:GNOME/gvdb

build-depends:
  - pkgs/meson.bst
  - bootstrap/stage1/bash.bst
  - bootstrap/stage1/make.bst
  - bootstrap/stage1/glibc.bst
  - bootstrap/stage1/coreutils.bst
  - bootstrap/stage1/sed.bst
  - bootstrap/stage1/grep.bst
  - bootstrap/stage1/glib.bst
  - bootstrap/stage1/pkgconf.bst
  - pkgs/glibc.bst
  - pkgs/gcc.bst
  - pkgs/zstd.bst
  - pkgs/cmake.bst
  - pkgs/libffi.bst

depends:
  - pkgs/zlib.bst
  - pkgs/pcre2.bst
  - pkgs/gobject-introspection.bst

variables:
  meson-local: >-
    -D introspection=enabled
    -D selinux=disabled # TODO

environment:
  ZLIB_LIBS: ""
  ZLIB_CFLAGS: ""
  PKG_CONFIG_PATH: "/usr/lib/pkgconfig:/usr/share/pkgconfig"
