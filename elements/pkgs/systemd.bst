kind: meson

sources:
  - kind: git_repo
    url: github:systemd/systemd.git
    track: v*
    exclude:
      - "*rc*"

build-depends:
  - pkgs/meson.bst
  - groups/autotools.bst
  - pkgs/diffutils.bst
  - pkgs/findutils.bst
  - pkgs/gperf.bst
  - pkgs/python/jinja2.bst
  - pkgs/python/elfutils.bst
  - pkgs/python.bst
  - pkgs/gettext.bst
  - pkgs/cmake.bst
  - pkgs/git.bst
  - pkgs/pkgconf.bst
  - pkgs/rsync.bst
  - pkgs/curl.bst
  - pkgs/qrencode.bst
  - pkgs/libxkbcommon.bst
  - pkgs/kmod.bst
  - pkgs/libseccomp.bst

depends:
  - pkgs/gnutls.bst
  - pkgs/libaudit.bst
  - pkgs/elfutils.bst
  - pkgs/acl.bst
  - pkgs/zstd.bst
  - pkgs/openssl3.bst
  - pkgs/bzip2.bst
  - pkgs/zstd.bst
  - pkgs/linux-pam.bst
  - pkgs/os-release.bst
  - pkgs/libffi.bst
  - pkgs/util-linux.bst
  - pkgs/python/pefile.bst
  - pkgs/lz4.bst
  - pkgs/xz.bst
  - pkgs/pcre2.bst
  - pkgs/libidn2.bst
  - pkgs/libarchive.bst
  - pkgs/libbpf.bst
  - pkgs/p11-kit.bst

runtime-depends:
  - pkgs/gcc-libs.bst

variables:
  meson-local: >-
    -D sbat-distro=meowmeowlinux 
    -D sbat-distro-summary="Meow Meow Linux"
    -D sbat-distro-url="https://git.hackclub.app/meowmeowlinux"
    -D sbat-distro-version="rolling"
    -D repart=enabled
    -D sysupdate=enabled
    -D sysupdated=enabled
    -D first-boot-full-preset=true

environment:
  SOURCE_DATE_EPOCH: 1767225600 # Start of 2026.
