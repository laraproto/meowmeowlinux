kind: autotools

sources:
  - kind: git_repo
    url: openldap:openldap/OpenLDAP
    track: OPENLDAP_REL_ENG_*_*_*

build-depends:
  - groups/autotools.bst
  - pkgs/diffutils.bst
  - pkgs/findutils.bst

depends:
  - pkgs/openssl3.bst

config:
  build-commands:
    - |
