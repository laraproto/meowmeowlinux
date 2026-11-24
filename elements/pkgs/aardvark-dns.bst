kind: make

sources:
  - kind: git_repo
    url: github:containers/aardvark-dns
    track: v*
  - kind: cargo
    url: "cargo:"

build-depends:
  - groups/autotools.bst
  - pkgs/rust.bst
