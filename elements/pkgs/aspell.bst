kind: autotools

sources:
  - kind: gnu
    name: aspell

build-depends:
  - groups/autotools.bst

depends:
  - pkgs/which.bst

config:
  install-commands:
    (>):
      - |
        ln -svfn aspell-0.60 %{install-root}/usr/lib/aspell
