kind: autotools

sources:
  - kind: gnu
    name: autogen

build-depends:
  - groups/autotools.bst
  - pkgs/pkgconf.bst
  - pkgs/findutils.bst
  - pkgs/which.bst

depends:
  - pkgs/guile2.bst

variables:
  conf-local: --disable-dependency-tracking

environment:
  CFLAGS: "-Wno-error=discarded-qualifiers -Wno-error=unused-but-set-variable"
