kind: meson

sources:
  - kind: git_repo
    url: fdo:xdg/shared-mime-info
    track: 2.*
  - kind: git_repo
    url: fdo:xdg/xdgmime
    track: master
    directory: subprojects/xdgmime

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/glib.bst
  - pkgs/libxml2.bst
  - pkgs/gettext.bst
  - pkgs/pkgconf.bst

variables:
  meson-local: -D update-mimedb=true -D build-spec=false
