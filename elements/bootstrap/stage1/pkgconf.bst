kind: meson

(@):
  - elements/bootstrap/common.yml

sources:
  - kind: git_repo
    url: github:pkgconf/pkgconf
    track: "pkgconf-*.*.*"

build-depends:
  - bootstrap/stage1/stage1.bst
  - bootstrap/stage1/zstd.bst
  - bootstrap/stage1/meson.bst

config:
  install-commands:
    (>):
      - |
        mkdir -pv %{install-root}/tools/bin
        ln -sf pkgconf %{install-root}/tools/bin/pkg-config
