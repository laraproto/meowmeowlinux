kind: make

sources:
  - kind: git_repo
    url: github:containers/netavark
    track: v*
  - kind: cargo2
    url: "cargo:"

build-depends:
  - groups/autotools.bst
  - pkgs/rust.bst
  - pkgs/protobuf.bst
  - pkgs/findutils.bst
  - pkgs/go-md2man.bst

depends:
  - pkgs/aardvark-dns.bst
