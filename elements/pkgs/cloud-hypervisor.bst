kind: manual

sources:
  - kind: git_repo
    url: github:cloud-hypervisor/cloud-hypervisor
    track: v*
  - kind: cargo2
    url: "cargo:"
    git-mirrors:
      https://github.com/: "github:"
    ref:
      - kind: git
        commit: 7975fe0e59000e8c41cb1d58fbd39ffa102e5b27
        repo: github:firecracker-microvm/micro-http
        query:
          branch: main
        name: micro_http
        version: 0.1.0

build-depends:
  - groups/autotools.bst
  - pkgs/flex.bst
  - pkgs/bison.bst
  - pkgs/rust.bst

depends:
  - groups/minimum.bst
  - pkgs/qemu.bst

config:
  build-commands:
    - cargo build --release
  install-commands:
    - install -vDm 755 target/release/cloud-hypervisor %{install-root}/usr/bin/cloud-hypervisor
