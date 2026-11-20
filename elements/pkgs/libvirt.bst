kind: meson

sources:
  - kind: git_repo
    url: gitlab:libvirt/libvirt
    track: v*
    exclude:
      - v*-*

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/curl.bst
  - pkgs/openssh.bst
  - pkgs/libxml2.bst
  - pkgs/libxslt.bst
  - pkgs/glib.bst
  - pkgs/pkgconf.bst
  - pkgs/gnutls.bst

depends:
  - pkgs/qemu.bst

variables:
  meson-local: >-
    -D no_git=true
    -D docs=disabled
    -D system=true
    -D driver_qemu=enabled
