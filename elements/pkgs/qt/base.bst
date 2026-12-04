kind: cmake

sources:
  - kind: git_repo
    url: qt:qt/qtbase
    track: v6*
    exclude:
      - v*-*

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/wayland.bst
  - pkgs/openssl3.bst
  - pkgs/dbus-broker.bst # TODO: WORLD REBUILD - This should be pkgs/dbus.bst
  - pkgs/mesa.bst
  - pkgs/wayland.bst
  - pkgs/alsa-lib.bst
  - pkgs/systemd.bst
  - pkgs/libxcb.bst
  - pkgs/sqlite.bst
  - pkgs/glib.bst
  - pkgs/libpng.bst
  - pkgs/protobuf.bst
  - pkgs/sqlite.bst
  - pkgs/harfbuzz.bst
  - pkgs/libxkbcommon.bst
  - pkgs/systemd.bst
  - pkgs/libjpeg.bst
  - pkgs/libinput.bst
  - pkgs/bzip2.bst
  - pkgs/libxcursor.bst
  - pkgs/xcb-util.bst
  - pkgs/libxcb-cursor.bst
  - pkgs/libxv.bst
  - pkgs/libxtst.bst
  - pkgs/libxcb-wm.bst
  - pkgs/libxcb-keysyms.bst

variables:
  cmake-local: >-
    -D openssl=linked
    -D dbus=linked
    -D QT_FEATURE_xcb=ON
    -D QT_FEATURE_wayland=ON
    -D QT_QPA_DEFAULT_PLATFORM=wayland
