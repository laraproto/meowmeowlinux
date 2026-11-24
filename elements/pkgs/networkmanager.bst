kind: meson

sources:
  - kind: git_repo
    url: fdo-git:NetworkManager/NetworkManager
    track: "*.*.*"
    exclude:
      - "*-*"
  - kind: local
    path: files/NetworkManager
    directory: NetworkManager

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/glib.bst
  - pkgs/gobject-introspection.bst
  - pkgs/cmake.bst
  - pkgs/gettext.bst
  - pkgs/glib.bst
  - pkgs/findutils.bst

depends:
  - pkgs/libaudit.bst
  - pkgs/libpsl.bst
  - pkgs/nftables.bst
  - pkgs/systemd.bst
  - pkgs/newt.bst
  - pkgs/curl.bst
  - pkgs/libndp.bst
  - pkgs/libnvme.bst
  - pkgs/wpa-supplicant.bst
  - pkgs/upower.bst
  - pkgs/nss.bst
  - pkgs/libbpf.bst
  - pkgs/p11-kit.bst
  - pkgs/pygobject.bst
  # TODO - pkgs/modemmanager.bst
  - pkgs/dnsmasq.bst

runtime-depends:
  - pkgs/polkit.bst

variables:
  meson-local: >-
    -D nmtui=true
    -D qt=false
    -D selinux=false
    -D ppp=false
    -D modem_manager=false
    -D ovs=false
    -D nm_cloud_setup=false
    -D clat=false
    -D tests=no
    -D man=false

config:
  install-commands:
    (>):
      - |
        mkdir -pv %{install-root}/etc
        cp -r NetworkManager %{install-root}/etc
      - |
        mkdir -pv %{install-root}/usr/share/polkit-1/rules.d
        cat <<EOF >> %{install-root}/usr/share/polkit-1/rules.d/org.freedesktop.NetworkManager.rules
        polkit.addRule(function(action, subject) {
            if (action.id == "org.freedesktop.NetworkManager.settings.modify.system" &&
                subject.isInGroup("wheel") &&
                subject.local) {
                return polkit.Result.YES;
            }
        });
        EOF
