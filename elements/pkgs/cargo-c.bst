kind: manual

sources:
  - kind: git_repo
    url: github:lu-zero/cargo-c
    track: v*
  - kind: remote
    url: github:lu-zero/cargo-c/releases/latest/download/Cargo.lock
  - kind: cargo2
    url: "cargo:"

build-depends:
  - groups/autotools.bst
  - pkgs/pkgconf.bst

depends:
  - pkgs/rust.bst
  - pkgs/openssh.bst
  - pkgs/sqlite.bst

config:
  build-commands:
    - |
      cargo build --release
  install-commands:
    - |
      mkdir -pv %{install-root}%{bindir}
      install -vDm755 target/release/cargo-* %{install-root}%{bindir}
