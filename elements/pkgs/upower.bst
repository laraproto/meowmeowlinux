kind: meson

sources:
  - kind: git_repo
    url: fdo-git:upower/upower
    track: v*.*.*

build-depends:
  - pkgs/meson.bst
  - groups/autotools.bst
  - pkgs/glib.bst
  - pkgs/pkgconf.bst
  - pkgs/gettext.bst

depends:
  - pkgs/libusb.bst
  - pkgs/libgudev.bst
  - pkgs/polkit.bst

variables:
  meson-local: -D man=false -D gtk-doc=false
