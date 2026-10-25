kind: autotools

sources:
  - kind: git_repo
    url: gitlab:chrony/chrony
    track: "*.*"
    exclude:
      - "*-*"

build-depends:
  - groups/autotools.bst
  - pkgs/pkgconf.bst
  - pkgs/bison.bst
  - pkgs/asciidoctor.bst

depends:
  - pkgs/nss.bst
  - pkgs/libcap-ng.bst
  - pkgs/libseccomp.bst
  - pkgs/libedit.bst

variables:
  build-dir: .
