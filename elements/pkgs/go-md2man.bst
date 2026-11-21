kind: manual

sources:
  - kind: git_repo
    url: github:cpuguy83/go-md2man
    track: v*
  - kind: go_module
    url: github:russross/blackfriday
    module: github.com/russross/blackfriday/v2

build-depends:
  - pkgs/go.bst

depends:
  - groups/minimum.bst

config:
  build-commands:
    - |
      go build -mod=vendor -o go-md2man .
  install-commands:
    - |
      install -Dm755 go-md2man %{install-root}/usr/bin/go-md2man
    # Docs
    - |
      ./go-md2man -in=go-md2man.1.md -out=go-md2man.1
      install -Dm755 go-md2man.1 %{install-root}/usr/share/man/man1/go-md2man.1
