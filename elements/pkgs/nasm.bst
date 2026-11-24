kind: manual

sources:
  - kind: git_repo
    url: github:netwide-assembler/nasm
    track: nasm-*
    exclude:
      - nasm-*rc*

build-depends:
  - groups/autotools.bst
  - pkgs/automake.bst
  - pkgs/findutils.bst
  - pkgs/xz.bst
  # TODO: xmlto & asciidoc

variables:
  build-dir: .

config:
  configure-commands:
    - ./autogen.sh
    - ./configure --prefix=%{prefix}
  build-commands:
    - make
  install-commands:
    - make DESTDIR=%{install-root} install
