kind: meson

sources:
  - kind: git_repo
    url: fdo:pipewire/wireplumber
    track: 0.*

build-depends:
  - pkgs/meson.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/systemd.bst
  - pkgs/pipewire.bst
  - pkgs/glib.bst
  - pkgs/lua.bst

variables:
  meson-local: -D system-lua=true
