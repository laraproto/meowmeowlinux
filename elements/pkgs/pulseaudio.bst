kind: meson

sources:
  - kind: git_repo
    url: fdo:pulseaudio/pulseaudio
    track: v*.*
    exclude:
      - v*.99.*

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/git.bst
  - pkgs/pkgconf.bst
  - pkgs/doxygen.bst

depends:
  - pkgs/alsa-lib.bst
  - pkgs/libsndfile.bst
  - pkgs/dbus.bst
  - pkgs/systemd.bst
  - pkgs/libx11.bst

variables:
  meson-local: >-
    -D man=false
    -D tests=false
    -D daemon=false

config:
  configure-commands:
    (<):
      - echo 17.0 > .tarball-version
