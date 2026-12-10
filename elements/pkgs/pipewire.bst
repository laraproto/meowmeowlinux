kind: meson

sources:
  - kind: git_repo
    url: fdo:pipewire/pipewire
    track: "*.*"

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/pkgconf.bst
  - pkgs/gettext.bst
  - pkgs/findutils.bst

depends:
  - pkgs/alsa-lib.bst
  - pkgs/ffmpeg.bst
  - pkgs/dbus.bst
  - pkgs/pulseaudio.bst
  - pkgs/libxfixes.bst
  - pkgs/libcanberra.bst
  - pkgs/libusb.bst

variables:
  meson-local: -D session-managers="[]"
