kind: make

sources:
  - kind: git_repo
    url: github:systemd/zram-generator
    track: v*.*.*
  - kind: cargo
    url: "cargo:"
  - kind: local
    path: files/zram-generator.conf

build-depends:
  - groups/minimum.bst
  - pkgs/rust.bst
  - pkgs/make.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/systemd.bst

config:
  install-commands:
    (>):
      - |
        mkdir -pv %{install-root}/usr/lib/systemd/zram-generator.conf
        cp -v zram-generator.conf %{install-root}/usr/lib/systemd/zram-generator.conf
