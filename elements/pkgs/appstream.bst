kind: meson

sources:
  - kind: git_repo
    url: github:ximion/appstream
    track: v1.*

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/pkgconf.bst
  - pkgs/glib.bst
  - pkgs/curl.bst
  - pkgs/openssl3.bst
  - pkgs/gperf.bst
  - pkgs/itstool.bst
  - pkgs/bash-completion.bst

depends:
  - pkgs/libfyaml.bst
  - pkgs/libxml2.bst
  - pkgs/libxmlb.bst
  - pkgs/systemd.bst
  - pkgs/wayland.bst
  - pkgs/gettext.bst
  - pkgs/qt/base.bst

variables:
  meson-local: -D stemming=false -D man=false -D apidocs=false
