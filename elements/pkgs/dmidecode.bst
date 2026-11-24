kind: make

sources:
  - kind: tar
    url: nongnu:dmidecode/dmidecode-3.7.tar.xz

build-depends:
  - groups/autotools.bst

variables:
  make-args: prefix=%{prefix} sbindir=%{sbindir}
