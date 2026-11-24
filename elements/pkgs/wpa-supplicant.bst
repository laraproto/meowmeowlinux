kind: make

sources:
  - kind: tar
    url: w1fi:wpa_supplicant-2.12.tar.gz

build-depends:
  - groups/autotools.bst
  - pkgs/libxml2.bst

depends:
  - pkgs/libnl.bst
  - pkgs/openssl3.bst
  - pkgs/dbus.bst
  - pkgs/pkgconf.bst
  - pkgs/systemd.bst

variables:
  make-args: BINDIR=/usr/bin LIBDIR=/usr/lib

config:
  configure-commands:
    - |
      # The default configuration is good enough
      cp wpa_supplicant/defconfig wpa_supplicant/.config
  install-commands:
    - |
      mkdir -pv %{install-root}/usr/bin
      install -vDm755 wpa_supplicant/wpa_{supplicant,passphrase,cli} %{install-root}/usr/bin/
    - |
      mkdir -pv %{install-root}/usr/lib/systemd/system
      install -vDm644 wpa_supplicant/systemd/*.service %{install-root}/usr/lib/systemd/system/
    - |
      mkdir -pv %{install-root}/usr/share/dbus-1/system-services
      install -vDm644 wpa_supplicant/dbus/fi.w1.wpa_supplicant1.service %{install-root}/usr/share/dbus-1/system-services/
    - |
      mkdir -pv %{install-root}/usr/share/dbus-1/system.d
      install -vDm644 wpa_supplicant/dbus/dbus-wpa_supplicant.conf %{install-root}/usr/share/dbus-1/system.d/wpa_supplicant.conf
