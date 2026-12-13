kind: meson

sources:
  - kind: git_repo
    url: github:libfuse/libfuse
    track: fuse-*.*.*
    exclude:
      - "*rc*"

build-depends:
  - groups/autotools.bst
  - pkgs/meson.bst
  - pkgs/pkgconf.bst
  - pkgs/passwd.bst

depends:
  - pkgs/systemd.bst

variables:
  meson-local: -D useroot=false -D initscriptdir=""
