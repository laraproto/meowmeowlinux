kind: meson

sources:
  - kind: git_repo
    url: gitlab:libvirt/libvirt
    track: v*
    exclude:
      - v*-*
  - kind: git
    url: gitlab:qemu-project/keycodemapdb
    track: master
    directory: subprojects/keycodemapdb

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/curl.bst
  - pkgs/openssh.bst
  - pkgs/libxml2.bst
  - pkgs/libxslt.bst
  - pkgs/glib.bst
  - pkgs/pkgconf.bst
  - pkgs/gettext.bst
  - pkgs/json-c.bst
  - pkgs/libcap-ng.bst
  - pkgs/polkit.bst
  - pkgs/cmake.bst
  - pkgs/libaudit.bst
  - pkgs/bash-completion.bst
  - pkgs/acl.bst
  - pkgs/attr.bst
  - pkgs/openssh.bst

depends:
  - pkgs/qemu.bst
  - pkgs/libpciaccess.bst
  - pkgs/ncurses.bst
  - pkgs/libtirpc.bst
  - pkgs/gnutls.bst
  - pkgs/gcc-libs.bst
  - pkgs/dmidecode.bst

runtime-depends:
  - pkgs/dnsmasq.bst
  - pkgs/cloud-hypervisor.bst
  - pkgs/dmidecode.bst
  - pkgs/gettext.bst

variables:
  meson-local: >-
    -D no_git=true
    -D docs=disabled
    -D system=true
    -D driver_qemu=enabled
    -D driver_libvirtd=enabled
    -D driver_remote=enabled

config:
  install-commands:
    (>):
      - mv %{install-root}/usr/lib64/* %{install-root}/usr/lib/.
      - rmdir %{install-root}/usr/lib64
