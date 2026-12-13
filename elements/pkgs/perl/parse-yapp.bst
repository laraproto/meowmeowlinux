kind: makemaker

sources:
  - kind: cpan
    name: Parse::Yapp
    index: "cpan:"

build-depends:
  - pkgs/make.bst

depends:
  - groups/minimum.bst
  - pkgs/perl.bst

variables:
  make-install: make DESTDIR=%{install-root}/ pure_install
