kind: meson

sources:
  - kind: git_repo
    url: github:fwupd/fwupd
    track: 2.*

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/diffutils.bst
  - pkgs/pkgconf.bst
  - pkgs/sqlite.bst
  - pkgs/polkit.bst
  - pkgs/hwdata.bst
  - pkgs/xz.bst
  - pkgs/python/jinja2.bst
  - pkgs/python.bst
  - pkgs/gettext.bst
  - pkgs/gzip.bst

depends:
  - groups/minimum.bst
  - pkgs/libxmlb.bst
  - pkgs/glib.bst
  - pkgs/curl.bst
  - pkgs/libusb.bst
  - pkgs/libdrm.bst

variables:
  meson-local: -D docs=disabled -D plugin_uefi_capsule_splash=false
