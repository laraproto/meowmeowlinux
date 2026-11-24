kind: cmake

sources:
  - kind: tar
    url: qt:qt/6.12/6.12.0/single/qt-everywhere-src-6.12.0.tar.xz

build-depends:
  - groups/autotools.bst
  - pkgs/cmake.bst

depends:
  - groups/xorg.bst
  - pkgs/wayland.bst
  - pkgs/openssl3.bst
  - pkgs/dbus-broker.bst
  - pkgs/mesa.bst
  - pkgs/wayland.bst
  - pkgs/alsa-lib.bst
  - pkgs/systemd.bst
  - pkgs/libxcb.bst
  - pkgs/sqlite.bst
  - pkgs/glib.bst
  - pkgs/libpng.bst
  - pkgs/protobuf.bst

variables:
  cmake-local: >-
    -D FEATURE_openssl_linked=ON
    -D FEATURE_system_sqlite=ON
    -D FEATURE_system_xcb_xinput=ON

config:
  install-commands:
    (>):
      - |
        mkdir -pv %{install-root}/usr/include/qt6xcb-private
        cp -rv src/plugins/platforms/xcb/*.h %{install-root}/usr/include/qt6xcb-private/
        cp -rv src/plugins/platforms/xcb/gl_integrations/*.h %{install-root}/usr/include/qt6xcb-private/gl_integrations/
