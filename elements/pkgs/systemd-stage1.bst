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
  - pkgs/acl.bst
  - pkgs/elfutils.bst
  - pkgs/lz4.bst

depends:
  - pkgs/os-release.bst
  - pkgs/gcc-libs.bst
  - pkgs/python/pefile.bst

variables:
  meson-local: >-
    -D sbat-distro=meowmeowlinux 
    -D sbat-distro-summary="Meow Meow Linux"
    -D sbat-distro-url="https://git.hackclub.app/meowmeowlinux"
    -D sbat-distro-version="rolling"
